#' Dog gene annotations from Ensembl release 116
#'
#' @format A tibble with 10 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts, human_homolog from Ensembl
#' @source \code{read_biomart("human", version = 116)}
#' @examples
#' dog116
#' attr(dog116, "downloaded")
#' dplyr::count(dog116, biotype, sort = TRUE)
"dog116"

#' Human gene annotations from Ensembl release 116
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("human", version = 116)}
#' @examples
#' human116
#' attr(human116, "downloaded")
#' dplyr::count(human116, biotype, sort = TRUE)
"human116"

#' Mouse gene annotations from Ensembl release 116
#'
#' @format A tibble with 10 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts, human_homolog from MGI 6.24.
#' @source \code{read_biomart("mouse", version = 116)}.
#'  the \code{mouse.R} file in the \code{data-raw} directory for details.
#' @examples
#' mouse116
#' dplyr::filter(mouse116[, c(1:4,10)], grepl(",", human_homolog))
#' dplyr::count(mouse116, biotype, sort = TRUE)
"mouse116"

#' Rat gene annotations from Ensembl release 116 with human homologs from Ensembl
#'
#' @format A tibble with 10 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts, human_homolog from Ensembl
#' @source \code{read_biomart("rat", version = 116)}
#' @examples
#' rat116
#' dplyr::count(rat116, biotype, sort = TRUE)
"rat116"

#' Fruitfly gene annotations from Ensembl release 114
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("fly", version = 114)}
#' @examples
#' fly114
#' dplyr::count(fly114, biotype, sort = TRUE)
"fly114"

#' Rat gene annotations from Ensembl release 114
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("rat", version = 114)}
#' @examples
#' rat114
#' dplyr::count(rat114, biotype, sort = TRUE)
"rat114"

#' Human gene annotations from Ensembl release 114
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("human", version = 114)}
#' @examples
#' human114
#' attr(human114, "downloaded")
#' dplyr::count(human114, biotype, sort = TRUE)
"human114"

#' Mouse gene annotations from Ensembl release 114
#'
#' @format A tibble with 10 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts, human_homolog from MGI 6.14.
#' @source \code{read_biomart("mouse", version = 114)}.
#'  the \code{mouse.R} file in the \code{data-raw} directory for details.
#' @examples
#' mouse114
#' dplyr::filter(mouse114[, c(1:4,10)], grepl(",", human_homolog))
#' dplyr::count(mouse114, biotype, sort = TRUE)
"mouse114"

#' Human gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("human", version = 112)}
#' @examples
#' human112
#' attr(human112, "downloaded")
#' dplyr::count(human112, biotype, sort = TRUE)
"human112"

#' Mouse gene annotations from Ensembl release 112
#'
#' @format A tibble with 10 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts, human_homolog from MGI 6.14.
#' @source \code{read_biomart("mouse", version = 112)}.
#'  the \code{mouse.R} file in the \code{data-raw} directory for details.
#' @examples
#' mouse112
#' dplyr::filter(mouse112[, c(1:4,10)], grepl(",", human_homolog))
#' dplyr::count(mouse112, biotype, sort = TRUE)
"mouse112"

#' Fruitfly gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("fly", version = 112)}
#' @examples
#' fly112
#' dplyr::count(fly112, biotype, sort = TRUE)
"fly112"

#' Rat gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("rat", version = 112)}
#' @examples
#' rat112
#' dplyr::count(rat112, biotype, sort = TRUE)
"rat112"

#' Pig gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("pig", version = 112)}
#' @examples
#' pig112
#' dplyr::count(pig112, biotype, sort = TRUE)
"pig112"

#' Sheep gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("sheep", version = 112)}.
#' @examples
#' sheep112
#' dplyr::count(sheep112, biotype, sort = TRUE)
"sheep112"

#' Rabbit gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("rabbit", version = 112)}
#' @examples
#' rabbit112
#' dplyr::count(rabbit112, biotype, sort = TRUE)
"rabbit112"

#' Vervet gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("vervet", version = 112)}
#' @examples
#' vervet112
"vervet112"

#' Roundworm (C. elegans) gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("roundworm", version = 112)}
#' @examples
#' worm112
#' dplyr::count(worm112, biotype, sort = TRUE)
"worm112"

#' Zebrafish gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("zebrafish", version = 112)}
#' @examples
#' zebrafish112
#' dplyr::count(zebrafish112, biotype, sort = TRUE)
"zebrafish112"

#' Yeast (S. cerevisiae) gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("yeast", version = 112)}. Gene names have been replaced
# with names from SGD.
#' @examples
#' yeast112
#' dplyr::count(yeast112, biotype, sort = TRUE)
"yeast112"

#' Elephant gene annotations from Ensembl release 112
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("yeast", version = 112)}
#' @examples
#' elephant112
#' dplyr::count(elephant112, biotype, sort = TRUE)
"elephant112"

#' Human gene annotations from Ensembl release 102
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("human", version = 102)}
#' @examples
#' human102
#' attr(human102, "downloaded")
#' dplyr::count(human102, biotype, sort = TRUE)
"human102"

#' Mouse gene annotations from Ensembl release 102
#'
#' @format A tibble with 10 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts, human_homolog from MGI 6.14.
#' @source \code{read_biomart("mouse", version = 102)}.
#'  the \code{mouse.R} file in the \code{data-raw} directory for details.
#' @examples
#' mouse102
#' dplyr::filter(mouse102[, c(1:4,10)], grepl(",", human_homolog))
#' dplyr::count(mouse102, biotype, sort = TRUE)
"mouse102"

#' Human gene annotations from Ensembl release 92
#'
#' @format A tibble with 9 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts
#' @source \code{read_biomart("human", version = 92)}
#' @examples
#' human92
#' attr(human92, "downloaded")
#' dplyr::count(human92, biotype, sort = TRUE)
"human92"

#' Mouse gene annotations from Ensembl release 92
#'
#' @format A tibble with 10 columns: id, gene_name, biotype, chromosome,
#' start, end, strand, description, transcripts, human_homolog from MGI 6.14.
#' @source \code{read_biomart("mouse", version = 92)}.
#'  the \code{mouse.R} file in the \code{data-raw} directory for details.
#' @examples
#' mouse92
#' dplyr::filter(mouse92[, c(1:4,10)], grepl(",", human_homolog))
#' dplyr::count(mouse92, biotype, sort = TRUE)
"mouse92"

#' Mouse and human homologs from MGI 6.24 last updated 11/11/2025
#'
#' @format A tibble with 4 columns:
#' \describe{
#'   \item{id}{ MGI ID }
#'   \item{mouse}{ Mouse gene symbol }
#'   \item{n}{ Number of human homologs}
#'   \item{human}{ Human gene symbol, comma-separated if more than two }
#' }
#' @source \url{http://www.informatics.jax.org/downloads/reports/HMD_HumanPhenotype.rpt}.
#' See the \code{data-raw} directory for code to download and group by mouse gene.
#' @examples
#' mgi
"mgi"

#' Human gene synonyms from HUGO downloaded on Nov 19, 2025
#'
#' @format A tibble with 3 columns: name, synonym, type column
#'
#' @source \url{https://g-a8b222.dd271.03c0.data.globus.org/pub/databases/genenames/hgnc/tsv/non_alt_loci_set.txt}
#' @examples
#' hugo
#' table(hugo$source)
"hugo"

#' Hallmark gene sets in MSigDB v2025.1.
#'
#' @format A list with 50 gene sets.  See \code{data_raw/msigdb.R} for details.
#'
#' @source \url{http://software.broadinstitute.org/gsea/msigdb/collections.jsp}
#' @examples
#' length(msig_hallmark)
#' msig_hallmark[1:3]
"msig_hallmark"

#' C2 pathways in the MSigDB v2025.1.
#'
#' @format A list of 9 pathway databases.  See \code{data_raw/msigdb.R} for details.
#'
#' @source \url{http://software.broadinstitute.org/gsea/msigdb/collections.jsp}
#' @examples
#' sapply(msig_pathways, length)
#' msig_pathways$KEGG[1:3]
"msig_pathways"

#' C3 motifs in the MSigDB v2025.1.
#'
#' @format A list of 2 lists including transcription factor and miRNA targets.
#' See \code{data_raw/msigdb.R} for details.
#'
#' @source \url{http://software.broadinstitute.org/gsea/msigdb/collections.jsp}
#' @examples
#' sapply(msig_motifs, length)
#' msig_motifs$MIR[1:3]
"msig_motifs"

#' C4 cancer sets in the MSigDB v2025.1.
#'
#' @format A list of 5 lists including CAR (Novartis carcinoma compendium),
#' GCM (Global Cancer Map), GNF2 (Human tissue compendium),  MODULE (Gene sets from Segal 2004),
#' and MORF (unpublished compendium).  See \code{data_raw/msigdb.R} for details.
#'
#' @source \url{http://software.broadinstitute.org/gsea/msigdb/collections.jsp}
#' @examples
#' sapply(msig_cancer, length)
#' msig_cancer$CAR[1:3]
"msig_cancer"

#' C5 Gene Ontology sets in the MSigDB v2025.1.
#'
#' @format A list of 3 ontologies with BP, MF, and CC.  See \code{data_raw/msigdb.R} for details.
#'
#' @source \url{http://software.broadinstitute.org/gsea/msigdb/collections.jsp}
#' @examples
#' sapply(msig_go, length)
#' msig_go$BP[1:3]
"msig_go"

#' C6 oncogenic signatures in the MSigDB v2025.1.
#'
#' @format A list with oncogenic signatures.  See \code{data_raw/msigdb.R} for details.
#'
#' @source \url{http://software.broadinstitute.org/gsea/msigdb/collections.jsp}
#' @examples
#' length(msig_oncogenic)
#' msig_oncogenic[1:3]
"msig_oncogenic"

#' C7 immunologic signatures in the MSigDB v2025.1.
#'
#' @format A list with immunologic signatures.  See \code{data_raw/msigdb.R} for details.
#'
#' @source \url{http://software.broadinstitute.org/gsea/msigdb/collections.jsp}
#' @examples
#' length(msig_immunologic)
#' msig_immunologic[1:3]
"msig_immunologic"

#' C8 cell type signature gene sets in the MSigDB v2025.1.
#'
#' @format A list with cell type signatures.  See \code{data_raw/msigdb.R} for details.
#'
#' @source \url{http://software.broadinstitute.org/gsea/msigdb/collections.jsp}
#' @examples
#' length(msig_celltype)
#' msig_celltype[1:3]
"msig_celltype"
