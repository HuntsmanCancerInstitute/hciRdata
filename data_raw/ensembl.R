
11/11/2025
MGI 6.24


# fix trailing commas in human homolog to avoid this error running fgsea_all
Error in .stopf("Empty strings are not allowed in %s", universeArg) :
  Empty strings are not allowed in names(stats)



24 HG1                          408
25 HG2                         1034
26 HG3                           29
27 HG4                           63
28 HG5                           15
29 HG6                            2
30 HG7                          281
31 HG9                           24
32 HSC                         5614




## Ensembl annotations


human116 <- read_biomart("human", version=116)



### ADD human homologs to mouse

mouse116 <- read_biomart("mouse", version=116)

mouse116$human_homolog <- ""
n <- match(mouse116$gene_name, mgi$mouse)
mouse116$human_homolog <- mgi$human[n]


#-------------



dog116 <- read_biomart("dog", version=116)
      rat116 <- read_biomart("rat", version=116)
      fly116 <- read_biomart("fly", version=116)


 dog116

---
    sheep116 <- read_biomart("sheep", version=116)
      pig116 <- read_biomart("pig", version=116)
   rabbit116 <- read_biomart("rabbit", version=116)
     worm116 <- read_biomart("worm", version=116)
   yeast116 <- read_biomart("yeast", version=116)
zebrafish116 <- read_biomart("zebrafish", version=116)
 elephant116 <- read_biomart("lafricana", version=116)
  vervet116  <- read_biomart("csabaeus", version=116)



### 68% of yeast genes names are missing, replace with SGD names.  Fixed in 100
prop.table(table(yeast116$gene_name==""))

# wget https://downloads.yeastgenome.org/curation/chromosomal_feature/SGD_features.tab

sgd <- read_tsv("SGD_features.txt", col_names = c("sgdid", "biotype", "qualifier",
"gene_name", "standard", "alias", "parent", "other_sgid", "chromosome",
"start", "stop", "strand", "pos", "coord", "seq", "description"), guess_max=11600)

n <- match(yeast116$id, sgd$gene_name)
yeast116$gene_name<- sgd$standard[n]


## Descriptions are now missing from fly, fixed in 116

# wget ftp://ftp.flybase.org/releases/FB2019_05/precomputed_files/synonyms/fb_synonym_fb_2019_05.tsv.gz
# grep "^FBgn" fb_synonym_fb_2019_05.tsv | cut -f1-4 > fly_genes.txt

table(is.na(fly116$description))
fly <- read_tsv("../data_raw/fly_genes.txt", col_names=c("id", "abbrev", "name", "description"))
n <- match(fly116$id, fly$id)
fly116$description <- fly$description[n]

##save

# setwd("~/Documents/R/packages/hciRdata/data")
save(mouse116, file = "mouse116.rda")
save(human116, file = "human116.rda")
save(  rat116, file =   "rat116.rda")
save(  dog116, file =   "dog116.rda")


save(  fly116, file =   "fly116.rda")

save(  rat116, file =   "~/Documents/R/packages/hciRdata/data/rat116.rda")

save(sheep116, file = "sheep116.rda")
save(  pig116, file =   "pig116.rda")
save(rabbit116, file="rabbit116.rda")
save(zebrafish116, file = "zebrafish116.rda")
save( worm116, file =  "worm116.rda")
save(yeast116, file = "yeast116.rda")
save(vervet116, file = "vervet116.rda")
save(elephant116, file = "elephant116.rda")



# RAT

v1 <- read_biomart("rat", attributes = c("ensembl_gene_id", "external_gene_name",
"hsapiens_homolog_ensembl_gene", "hsapiens_homolog_associated_gene_name",
 "hsapiens_homolog_perc_id"), version=116)
colnames(v1) <- c("geneid", "gene_name", "human_id", "human_gene", "perc_id")
v1 <- filter(v1, human_id !="")
## remove homologs with low percent identity
hist(v1$perc_id, br=40)
v1 <- filter(v1, perc_id> 30)

# Group human homologs by max percent identity.
v2 <- group_by(v1,  geneid , gene_name) %>%
      filter(perc_id == max(perc_id)) %>%    #
       group_by(geneid , gene_name, perc_id) %>%
        summarize(n=n_distinct(human_id),
           human_homolog = paste(unique(human_gene), collapse=",")) %>%
         ungroup()
# filter(v2, n>1)

#Join vervet annotations and homologs.
rat116 <- left_join(rat116, v2[ ,c(1,5)], by= c(id = "geneid") )

rat116$human_homolog <- gsub("^,|,$", "", rat116$human_homolog)

---

v1 <- read_biomart("dog", attributes = c("ensembl_gene_id", "external_gene_name",
"hsapiens_homolog_ensembl_gene", "hsapiens_homolog_associated_gene_name",
 "hsapiens_homolog_perc_id"), version=116)
colnames(v1) <- c("geneid", "gene_name", "human_id", "human_gene", "perc_id")
v1 <- filter(v1, human_id !="")
## remove homologs with low percent identity
hist(v1$perc_id, br=40)
v1 <- filter(v1, perc_id> 30)

# Group human homologs by max percent identity.
v2 <- group_by(v1,  geneid , gene_name) %>%
      filter(perc_id == max(perc_id)) %>%    #
       group_by(geneid , gene_name, perc_id) %>%
        summarize(n=n_distinct(human_id),
           human_homolog = paste(unique(human_gene), collapse=",")) %>%
         ungroup()
# filter(v2, n>1)

#Join vervet annotations and homologs.
dog116 <- left_join(dog116, v2[ ,c(1,5)], by= c(id = "geneid") )

dog116$human_homolog <- gsub("^,|,$", "", dog116$human_homolog)






## ADD ensembl homologs to other tables?


 v1 <- read_biomart("csabaeus", attributes = c("ensembl_gene_id", "external_gene_name",
 "hsapiens_homolog_ensembl_gene", "hsapiens_homolog_associated_gene_name",
  "hsapiens_homolog_perc_id"), version=116)
 colnames(v1) <- c("geneid", "gene_name", "human_id", "human_gene", "perc_id")
 v1 <- filter(v1, human_id !="")
## remove homologs with low percent identity
hist(v1$perc_id, br=40)
v1 <- filter(v1, perc_id> 50)

 # Group human homologs by max percent identity.
 v2 <- group_by(v1,  geneid , gene_name) %>%
       filter(perc_id == max(perc_id)) %>%    #
        group_by(geneid , gene_name, perc_id) %>%
         summarize(n=n_distinct(human_id),
            human_homolog = paste(unique(human_gene), collapse=",")) %>%
          ungroup()
 # filter(v2, n>1)

 #Join vervet annotations and homologs.
 vervet116 <- left_join(vervet116, v2[ ,c(1,5)], by= c(id = "geneid") )


----

# early release missing transcript count

human116 <- read_biomart("human", version=116)


x1 <- read_biomart("human", list= "attributes")

## NO transcript count!
filter(x1, grepl("transcript", name))

c("ensembl_gene_id", "external_gene_name", "gene_biotype", "chromosome_name",
"start_position", "end_position", "strand", "description", "transcript_count")  %in% x1$name


human116 <- read_biomart("human", version=116, attributes= c("ensembl_gene_id",
  "external_gene_name", "gene_biotype", "chromosome_name",
  "start_position", "end_position", "strand", "description") )


names(human116)[1:6] <- c("id", "gene_name", "biotype",
                  "chromosome", "start", "end")
human116$description <- gsub(" \\[.*\\]$", "", human116$description)
human116$description <- trimws(human116$description)
human116 <- dplyr::arrange(human116, id)
