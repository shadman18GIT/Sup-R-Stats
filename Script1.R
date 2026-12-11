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
## Merged dataset

Data <- merge(A2.cleaned, B2.cleaned, P2.cleaned, SE2b, TEAM_DATA)
