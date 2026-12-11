library("openxlsx")
library("here")
librarian::shelf(here)
here()
B2 <- openxlsx::read.xlsx(xlsxFile = here("B.xlsx"))
View(B2)
colnames(B2)
B2.cleaned <- B2[ ,c("Age","PH","MH","Belief","Gender", "Region")]
B2.cleaned$ID <- 62:99
NCOL(B2.cleaned)

A2 <- openxlsx::read.xlsx(xlsxFile = here("A.xlsx"))
View(A2)
colnames(A2)
A2.cleaned <- A2[ ,c("Age","PH","MH","Belief","Gender", "Region")]
A2.cleaned$ID <- 1:61

P2 <- openxlsx::read.xlsx(xlsxFile = here("P.xlsx"))
View(P2)
colnames(P2)
P2.cleaned <- P2[ ,c("Age","PH","MH","Belief","Gender", "Region")]
P2.cleaned$ID <- 100:126


SouthEast2 <- openxlsx::read.xlsx(xlsxFile=here("SouthEast.xlsx"))

SE2Cleaned <- SouthEast2[ ,c("Age","Phusical","Mental","Belief","Gender","Region")]

SE2Cleaned$ID <- 128:408

SE2Cleaned$PH <- unname(SE2Cleaned$Phusical)
SE2Cleaned$MH <- unname(SE2Cleaned$Mental)

SE2b <- SE2Cleaned[,c("Age", "PH", "MH" , "Belief", "Gender", "Region","ID")]

TEAM_DATA <- read.xlsx("TEAM-DATA.xlsx")
names(TEAM_DATA)[names(TEAM_DATA) == "PHI"] <- "PH"
names(TEAM_DATA)[names(TEAM_DATA) == "CMHI"] <- "MH"
TEAM_DATA$Region <- "Z"
TEAM_DATA <- TEAM_DATA[,c("Age", "PH", "MH" , "Belief", "Gender", "Region","ID")]

colnames(A2.cleaned)
colnames(B2.cleaned)
colnames(P2.cleaned)
colnames(SE2b)
colnames(TEAM_DATA)

str(A2.cleaned)
str(B2.cleaned)
str(P2.cleaned)
str(SE2b)
str(TEAM_DATA)

TEAM_DATA$Age <- as.numeric(TEAM_DATA$Age)
TEAM_DATA$ID <- as.character(TEAM_DATA$ID)
class(TEAM_DATA$ID)
A2.cleaned$ID <- as.character(A2.cleaned$ID)
B2.cleaned$ID <- as.character(B2.cleaned$ID)
P2.cleaned$ID <- as.character(P2.cleaned$ID)
SE2b$ID <- as.character(SE2b$ID)

## Merged dataset

DATA <- rbind(A2.cleaned, B2.cleaned, P2.cleaned, TEAM_DATA, SE2b)
head(DATA)
