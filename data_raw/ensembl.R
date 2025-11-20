
11/11/2025
MGI 6.24


## Ensembl annotations


human114 <- read_biomart("human", version=114)


# drop patch  and NOVEL_TEST

human114 <- filter(human114, !grepl( "^HSCHR|PATCH$", chromosome))

human114 <- filter(human114, !grepl( "NOVEL_TEST$", chromosome))


### ADD human homologs to mouse

mouse114 <- read_biomart("mouse", version=114)

mouse114$human_homolog <- ""
n <- match(mouse114$gene_name, mgi$mouse)
mouse114$human_homolog <- mgi$human[n]


#-------------




      rat114 <- read_biomart("rat", version=114)
      fly114 <- read_biomart("fly", version=114)


    sheep114 <- read_biomart("sheep", version=114)
      pig114 <- read_biomart("pig", version=114)
   rabbit114 <- read_biomart("rabbit", version=114)
     worm114 <- read_biomart("worm", version=114)
   yeast114 <- read_biomart("yeast", version=114)
zebrafish114 <- read_biomart("zebrafish", version=114)
 elephant114 <- read_biomart("lafricana", version=114)
  vervet114  <- read_biomart("csabaeus", version=114)



### 68% of yeast genes names are missing, replace with SGD names.  Fixed in 100
prop.table(table(yeast114$gene_name==""))

# wget https://downloads.yeastgenome.org/curation/chromosomal_feature/SGD_features.tab

sgd <- read_tsv("SGD_features.txt", col_names = c("sgdid", "biotype", "qualifier",
"gene_name", "standard", "alias", "parent", "other_sgid", "chromosome",
"start", "stop", "strand", "pos", "coord", "seq", "description"), guess_max=11400)

n <- match(yeast114$id, sgd$gene_name)
yeast114$gene_name<- sgd$standard[n]


## Descriptions are now missing from fly, fixed in 114

# wget ftp://ftp.flybase.org/releases/FB2019_05/precomputed_files/synonyms/fb_synonym_fb_2019_05.tsv.gz
# grep "^FBgn" fb_synonym_fb_2019_05.tsv | cut -f1-4 > fly_genes.txt

table(is.na(fly114$description))
fly <- read_tsv("../data_raw/fly_genes.txt", col_names=c("id", "abbrev", "name", "description"))
n <- match(fly114$id, fly$id)
fly114$description <- fly$description[n]

##save

# setwd("~/Documents/R/packages/hciRdata/data")
save(mouse114, file = "mouse114.rda")
save(human114, file = "human114.rda")
save(  rat114, file =   "rat114.rda")
save(  fly114, file =   "fly114.rda")



save(sheep114, file = "sheep114.rda")
save(  pig114, file =   "pig114.rda")
save(rabbit114, file="rabbit114.rda")
save(zebrafish114, file = "zebrafish114.rda")
save( worm114, file =  "worm114.rda")
save(yeast114, file = "yeast114.rda")
save(vervet114, file = "vervet114.rda")
save(elephant114, file = "elephant114.rda")



# RAT

v1 <- read_biomart("rat", attributes = c("ensembl_gene_id", "external_gene_name",
"hsapiens_homolog_ensembl_gene", "hsapiens_homolog_associated_gene_name",
 "hsapiens_homolog_perc_id"), version=114)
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
rat114 <- left_join(rat114, v2[ ,c(1,5)], by= c(id = "geneid") )



## ADD ensembl homologs to other tables?


 v1 <- read_biomart("csabaeus", attributes = c("ensembl_gene_id", "external_gene_name",
 "hsapiens_homolog_ensembl_gene", "hsapiens_homolog_associated_gene_name",
  "hsapiens_homolog_perc_id"), version=114)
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
 vervet114 <- left_join(vervet114, v2[ ,c(1,5)], by= c(id = "geneid") )


----

# early release missing transcript count

human114 <- read_biomart("human", version=114)


x1 <- read_biomart("human", list= "attributes")

## NO transcript count!
filter(x1, grepl("transcript", name))

c("ensembl_gene_id", "external_gene_name", "gene_biotype", "chromosome_name",
"start_position", "end_position", "strand", "description", "transcript_count")  %in% x1$name


human114 <- read_biomart("human", version=114, attributes= c("ensembl_gene_id",
  "external_gene_name", "gene_biotype", "chromosome_name",
  "start_position", "end_position", "strand", "description") )


names(human114)[1:6] <- c("id", "gene_name", "biotype",
                  "chromosome", "start", "end")
human114$description <- gsub(" \\[.*\\]$", "", human114$description)
human114$description <- trimws(human114$description)
human114 <- dplyr::arrange(human114, id)
