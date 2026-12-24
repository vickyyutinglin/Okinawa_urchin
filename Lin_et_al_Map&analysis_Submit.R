rm(list=ls())
library(ggplot2)#
library(tidyr)
library(dplyr)
library(sf)
library(grid)
library(ggspatial)
library(vegan)
library(ggrepel)
library(utils)
library(stats) 

setwd('')

###### Survey sites ######
site_all <- read.csv('Linetal_dataset_SiteInfo.csv', header = T, sep = ',')
site_sf <- st_as_sf(x = site_all, coords = c("Longitude","Latitude"), crs = "+proj=longlat +ellps=WGS84")
JP <- read_sf('geoBoundaries-JPN-ADM0.geojson')
JP.df.sf <- st_as_sf(JP, coords = c("long", "lat"), crs = "+proj=longlat +ellps=WGS84")

# Figure 1
ggplot() +
  geom_sf(data = JP.df.sf, color = "black", fill = 'antiquewhite')+
  geom_sf(data = site_sf, color = "red" , size = 2)+
  geom_sf_text(data = site_sf, size = 4.5, aes(label = Number),
               #nudge_x = c(-0.02, -0.02),
               #nudge_y = c(0.02, 0.02)
               )+
  xlab("Longitude") + ylab("Latitude") +
  coord_sf(xlim = c(127.5, 128.5), ylim = c(26, 26.89), expand = FALSE) +
  annotation_scale(location = "br", width_hint = 0.3) +
  annotation_north_arrow(location = "tr", which_north = "true", 
                         pad_x = unit(-0.1, "in"), pad_y = unit(0.1, "in"),
                         style = north_arrow_fancy_orienteering) +
  theme(panel.background = element_rect(fill = 'aliceblue')) 


###### Sea urchin community ######
urchin_all <- read.csv('Linetal_dataset_AllSeaUrchinData.csv', header = T, sep = ',')
genus_richness_table_no <- table(urchin_all$Site, urchin_all$Genus) 
genus_richness_table <- genus_richness_table_no
genus_richness <- apply(genus_richness_table>0,1,sum)
genus_richness_table[genus_richness_table!=0] <-1 # Table 1

# nmds
set.seed(1)
genus_richness_table <- as.data.frame.matrix(genus_richness_table) 
nmds.urchin <- metaMDS(genus_richness_table, distance = "jaccard")  
nmds.urchin$stress # check the stress value of nMDS
stressplot(nmds.urchin)

site.scores.urchin <- data.frame(rownames(scores(nmds.urchin)$sites), scores(nmds.urchin)$sites) # extract site scores
colnames(site.scores.urchin) <- c('Site','NMDS1','NMDS2')
site_sub <- site_all%>%
  select(Number = Number,
         Site = Site,
         Latitude = Latitude,
         Longitude = Longitude )

nmds.urchin.plot <- left_join(site.scores.urchin,site_sub, by = 'Site')
fit <- envfit(nmds.urchin, genus_richness_table, permutations = 0)
vec <- scores(fit, display = "vectors") %>%
  as.data.frame() %>%
  rownames_to_column("Genus")%>%
  mutate(NMDS1 = NMDS1 * 0.45,
    NMDS2 = NMDS2 * 0.45) 


# Figure 2
ggplot(data = nmds.urchin.plot) +
  geom_point(aes(x = NMDS1, y = NMDS2))  +
  geom_segment(data = vec,aes(x = 0, y = 0, xend = NMDS1, yend = NMDS2),
    arrow = arrow(length = unit(0.2, "cm")),
    colour = "firebrick",
    linewidth = 0.6
  )+
  geom_text_repel( aes(x = NMDS1, y = NMDS2, label = Number), size = 5, max.overlaps = Inf ) +
  geom_text_repel(data = vec, aes(x = NMDS1, y = NMDS2, label = Genus), size =5, color = "firebrick")
  
# Supplementary Material 3
ggplot(data = nmds.urchin.plot) +
  geom_point(aes(x = NMDS1, y = NMDS2))  +
  geom_segment(data = vec,aes(x = 0, y = 0, xend = NMDS1, yend = NMDS2),
               arrow = arrow(length = unit(0.2, "cm")),
               colour = "firebrick",
               linewidth = 0.6
  )+
  geom_text_repel( aes(x = NMDS1, y = NMDS2, label = Number, color = as.numeric(Latitude)), size = 5, max.overlaps = Inf ) +
  geom_text_repel(data = vec, aes(x = NMDS1, y = NMDS2, label = Genus), size = 5, color = "firebrick")+
  scale_color_gradient(low = "#132B43",
                       high = "#56B1F7",
                       na.value = "grey50")

# Supplementary Material 3
ggplot(data = nmds.urchin.plot) +
  geom_point(aes(x = NMDS1, y = NMDS2))  +
  geom_segment(data = vec,aes(x = 0, y = 0, xend = NMDS1, yend = NMDS2),
               arrow = arrow(length = unit(0.2, "cm")),
               colour = "firebrick",
               linewidth = 0.6
  )+
  geom_text_repel( aes(x = NMDS1, y = NMDS2, label = Number, color = as.numeric(Longitude)), size = 5 , max.overlaps = Inf ) +
  geom_text_repel(data = vec, aes(x = NMDS1, y = NMDS2, label = Genus), size = 5, color = "firebrick")+
  scale_color_gradient(low = "#132B43",
                       high = "#56B1F7",
                       na.value = "grey50")


ggplot(data = site.scores.urchin) +
  geom_point(aes(x = NMDS1, y = NMDS2))  +
  geom_point(data = species.scores.urchin, aes(x = NMDS1, y = NMDS2), color = 'red')  +
  geom_text_repel(data = species.scores.urchin, aes(x = NMDS1, y = NMDS2, label = Species, size =2.5), color = 'red')+
  geom_text_repel( aes(x = NMDS1, y = NMDS2, label = Site, color = as.numeric(Longitude), size =2.5 ),max.overlaps = Inf) +
  scale_color_gradient(low = '#cccccc', high ='black')

# Figure 3a
genus_richness_site <- data.frame(rownames(genus_richness_table), rowSums(genus_richness_table))  
colnames(genus_richness_site)<- c('Site','Richness')
genus_richness_site <- full_join(site_all,genus_richness_site, by = 'Site')

ggplot() +
  geom_sf(data = JP.df.sf, color = "black", fill = 'antiquewhite')+
  geom_point(data = genus_richness_site,  aes(x = Longitude, y = Latitude, fill = as.factor(Richness)),shape = 21,size =10, alpha = 0.95)+
  #scale_size_continuous(limits = c(0,5), range = c(3, 15)) + 
  scale_fill_manual(values = c('#fef0d9', '#fdcc8a','#fc8d59','#e34a33','#b30000'))+
  xlab("Longitude") + ylab("Latitude") +
  coord_sf(xlim = c(127.5, 128.5), ylim = c(26, 26.89), expand = FALSE) +
  annotation_scale(location = "br", width_hint = 0.3) +
  annotation_north_arrow(location = "tr", which_north = "true", 
                         pad_x = unit(-0.1, "in"), pad_y = unit(0.1, "in"),
                         style = north_arrow_fancy_orienteering) +
  theme(panel.background = element_rect(fill = 'aliceblue')) 


### Diadematidae sea urchin community ###
# genus richness
Diade_urchin_density <- genus_richness_table_no[,c(1,4)]

# Diadema
Diadema <- as.data.frame(Diade_urchin_density[,1])
den.diadema <- data.frame(rownames(Diadema),Diadema) 
colnames(den.diadema) <- c('Site','Counts')
site_all$Survey_area   <- site_all$Survey_length_m*2
den.diadema <- full_join(den.diadema, site_all, by = 'Site')
den.diadema$Density <- den.diadema$Counts/den.diadema$Survey_area
den.diadema <- den.diadema[order(den.diadema$Site), ]
mean.diadema <- mean(den.diadema$Density)
sd(den.diadema$Density)

# Figure 3b
den.diadema$Occurrence <- ifelse(den.diadema$Density==0,'absence', 'presence')
ggplot() +
  geom_sf(data = JP.df.sf, color = "black", fill = 'antiquewhite')+
  geom_point(data = den.diadema,  aes(x = Longitude, y = Latitude, size = Density,fill = Occurrence), shape = 21, alpha = 0.8)+
  scale_size_continuous(limits = c(0,0.01), range = c(3, 15)) + 
  scale_fill_manual(values = c("gray20",'coral'))+
  xlab("Longitude") + ylab("Latitude") +
  coord_sf(xlim = c(127.5, 128.5), ylim = c(26, 26.89), expand = FALSE) +
  annotation_scale(location = "br", width_hint = 0.3) +
  annotation_north_arrow(location = "tr", which_north = "true", 
                         pad_x = unit(-0.1, "in"), pad_y = unit(0.1, "in"),
                         style = north_arrow_fancy_orienteering) +
  theme(panel.background = element_rect(fill = 'aliceblue')) 

# Echinothrix
Echinothrix <- as.data.frame(Diade_urchin_density[,2])
den.echinothrix <- data.frame(rownames(Echinothrix),Echinothrix) 
colnames(den.echinothrix) <- c('Site','Counts')
site_all$Survey_area   <- site_all$Survey_length_m*2
den.echinothrix <- full_join(den.echinothrix, site_all, by = 'Site')
den.echinothrix$Density <-den.echinothrix$Counts/den.echinothrix$Survey_area
den.echinothrix <- den.echinothrix[order(den.echinothrix$Site), ]
mean.echinothrix <- mean(den.echinothrix$Density)
sd(den.echinothrix$Density)

# Figure 3c
den.echinothrix$Occurrence <- ifelse(den.echinothrix$Density==0,'absence', 'presence')
ggplot() +
  geom_sf(data = JP.df.sf, color = "black", fill = 'antiquewhite')+
  geom_point(data = den.echinothrix,  aes(x = Longitude, y = Latitude, size = Density, fill = Occurrence), shape = 21, alpha = 0.8)+
  scale_size_continuous(limits = c(0,0.01), range = c(3, 15)) + 
  scale_fill_manual(values = c("gray20",'coral'))+
  xlab("Longitude") + ylab("Latitude") +
  coord_sf(xlim = c(127.5, 128.5), ylim = c(26, 26.89), expand = FALSE) +
  annotation_scale(location = "br", width_hint = 0.3) +
  annotation_north_arrow(location = "tr", which_north = "true", 
                         pad_x = unit(-0.1, "in"), pad_y = unit(0.1, "in"),
                         style = north_arrow_fancy_orienteering) +
  theme(panel.background = element_rect(fill = 'aliceblue'))

### benthic habitat association
bentho <- read.csv('Linetal_dataset_BenthicCover.csv', header = T, sep = ',')
row.names(bentho) <- bentho$Site
bentho$Site <- NULL

bentho.fct <- read.csv('Linetal_dataset_Label.csv', header = T, sep = ',')
bentho.t <- as.data.frame(t(bentho))
bentho.t$MajorMorpho <- paste(bentho.fct$Major,bentho.fct$Morpho,sep ="_")

bentho.fct <- aggregate(.~MajorMorpho, bentho.t,sum)
row.names(bentho.fct) <- bentho.fct$MajorMorpho
bentho.fct$MajorMorpho <-NULL
bentho.fct <- as.data.frame(t(bentho.fct))
bentho.fct.per <- 100*(bentho.fct/rowSums(bentho.fct))
bentho.fct.per <- bentho.fct.per[,-c(13:17,19:22)]

Diadema.presence <- ifelse(den.diadema$Density <= 0,'0','1')
bentho.fct.per$Diadema.presence <- Diadema.presence
Echinothrix.presence <- ifelse(den.echinothrix$Density <= 0,'0','1')
bentho.fct.per$Echinothrix.presence <- Echinothrix.presence
bentho.fct.per$Site <- rownames(bentho.fct.per)
long.bentho.urchin <- pivot_longer(bentho.fct.per, cols = "CCA_CCA":"Unstable_substrate_Unstable_substrate", names_to = "bentho",
                                   values_to = "cover", values_drop_na = TRUE)

shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Macroalgae_Articulated_calcareouseous')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Macroalgae_Corticated_foliose')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Macroalgae_Corticated_macrophyte')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Macroalgae_Filamentous')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Turf_Turf')%>%select(cover))) # data is normal
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Seagrass_Seagrass')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'CCA_CCA')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Hard_coral_Arborescent')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Hard_coral_Bushy')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Hard_coral_Columnar')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Hard_coral_Encrusting')%>%select(cover))) # data is normal
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Hard_coral_Foliose')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Hard_coral_Massive')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Hard_coral_Tabular')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Unstable_substrate_Unstable_substrate')%>%select(cover)))
shapiro.test(unlist(long.bentho.urchin%>%filter(bentho == 'Stable_substrate_Stable_substrate')%>%select(cover)))

Diadema.MAC <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Macroalgae_Articulated_calcareouseous'))
Diadema.MCF <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Macroalgae_Corticated_foliose'))
Diadema.MCM <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Macroalgae_Corticated_macrophyte'))
Diadema.MMF <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Macroalgae_Filamentous'))
Diadema.MT <- t.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Turf_Turf'))
Diadema.S <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Seagrass_Seagrass'))
Diadema.CCA <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'CCA_CCA'))
Diadema.HCA <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Arborescent'))
Diadema.HCB <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Bushy'))
Diadema.HCC <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Columnar'))
Diadema.HCE <- t.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Encrusting'))
Diadema.HCF <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Foliose'))
Diadema.HCM <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Massive')) # different
Diadema.HCT <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Tabular'))
Diadema.US <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Unstable_substrate_Unstable_substrate')) # different
Diadema.SS <- wilcox.test(cover ~ Diadema.presence,long.bentho.urchin%>%filter(bentho == 'Stable_substrate_Stable_substrate'))

pvals <- c(Diadema.MAC$p.value,Diadema.MCF$p.value,Diadema.MCM$p.value,Diadema.MMF$p.value,Diadema.MT$p.value,Diadema.S$p.value,Diadema.CCA$p.value,
           Diadema.HCA$p.value,Diadema.HCB$p.value,Diadema.HCC$p.value,Diadema.HCE$p.value,Diadema.HCF$p.value,Diadema.HCM$p.value,
           Diadema.HCT$p.value,Diadema.US$p.value,Diadema.SS$p.value)
pvals_adj <- p.adjust(pvals, method = "BH")

sig_bh <- pvals_adj <= 0.05
results_Diadema <- data.frame(
  pvals = pvals,
  pvals_adj  = pvals_adj,
  sig   = sig_bh
)
results_Diadema

Maj <- rep( c('CCA',rep('HardCoral',7),rep('Macroalgae',4),'Seagrass','Substrate','Turf','Substrate'),21)
long.bentho.urchin$Maj <- Maj

# Supplementary Material 5
ggplot(long.bentho.urchin) +
  geom_boxplot(aes(x = Diadema.presence, y = cover, fill=Maj)) +
  geom_jitter(aes(x = Diadema.presence, y = cover, fill=Maj), color = 'black', shape = 21,width = 0.2, height = 0, alpha = 0.5, size = 2) +
  facet_wrap(vars(bentho), scales = "free_y")+
  theme_minimal() +
  scale_fill_manual(values=c('pink','chocolate3','chartreuse','chartreuse3','grey','darkgreen'))+
  scale_color_manual(values=c('pink','chocolate3','chartreuse','chartreuse3','grey','darkgreen'))

Echinothrix.MAC <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Macroalgae_Articulated_calcareouseous'))
Echinothrix.MCF <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Macroalgae_Corticated_foliose'))
Echinothrix.MCM <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Macroalgae_Corticated_macrophyte'))
Echinothrix.MF <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Macroalgae_Filamentous'))
Echinothrix.MT <- t.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Turf_Turf'))
Echinothrix.S <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Seagrass_Seagrass'))
Echinothrix.CCA <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'CCA_CCA'))
Echinothrix.HCA <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Arborescent'))
Echinothrix.HCB <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Bushy'))
Echinothrix.HCC <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Columnar'))
Echinothrix.HCE <- t.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Encrusting'))
Echinothrix.HCF <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Foliose'))
Echinothrix.HCM <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Massive'))
Echinothrix.HCT <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Hard_coral_Tabular'))
Echinothrix.US <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Unstable_substrate_Unstable_substrate'))
Echinothrix.SS <- wilcox.test(cover ~ Echinothrix.presence,long.bentho.urchin%>%filter(bentho == 'Stable_substrate_Stable_substrate'))

pvals <- c(Echinothrix.MAC$p.value,Echinothrix.MCF$p.value,Echinothrix.MCM$p.value,Echinothrix.MF$p.value,Echinothrix.MT$p.value,Echinothrix.S$p.value,Echinothrix.CCA$p.value,
           Echinothrix.HCA$p.value,Echinothrix.HCB$p.value,Echinothrix.HCC$p.value,Echinothrix.HCE$p.value,Echinothrix.HCF$p.value,Echinothrix.HCM$p.value,
           Echinothrix.HCT$p.value,Echinothrix.US$p.value,Echinothrix.SS$p.value)
pvals_adj <- p.adjust(pvals, method = "BH")
sig_bh <- pvals_adj <= 0.05
results_Echinothrix <- data.frame(
  pvals = pvals,
  pvals_adj  = pvals_adj,
  sig   = sig_bh
)
results_Echinothrix

# Supplementary Material 6
ggplot(long.bentho.urchin) +
  geom_boxplot(aes(x = Echinothrix.presence, y = cover, fill=Maj)) +
  geom_jitter(aes(x = Echinothrix.presence, y = cover, fill=Maj), color = 'black', shape = 21,width = 0.2, height = 0, alpha = 0.5, size = 2) +
  facet_wrap(vars(bentho), scales = "free_y")+
  theme_minimal() +
  scale_fill_manual(values=c('pink','chocolate3','chartreuse','chartreuse3','grey','darkgreen'))+
  scale_color_manual(values=c('pink','chocolate3','chartreuse','chartreuse3','grey','darkgreen'))

