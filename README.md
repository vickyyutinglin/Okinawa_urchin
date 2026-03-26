# Data from: Widespread scarcity of large herbivorous sea urchins on Okinawan reefs: implications for coral reef resilience

This is a repository for re-generating the analytical framework in Lin et al. (submitted to Regional Studies in Marine Science)

---

This README.md was generated on 2026-03-24 by Yuting Vicky Lin (vicky.linyuting@gmail.com). 

Data and script to replicate analyses in Lin et al. (submitted to Regional Studies in Marine Science). 

Lin YV, Singh T, Kimura LY, Gomez R, Nakamura T, Nozawa Y (submitted to Regional Studies in Marine Science) Widespread scarcity of large herbivorous sea urchins on Okinawan reefs: implications for coral reef resilience

A study from Prof. Yoko Nozawa Lab, Sesoko Marine Research Station, Tropical Biosphere Research Center, University of the Ryukyus, JAPAN

### Abstract

**English**

Sea urchins are key herbivores in coral reef ecosystems. In many coral reefs, large diadematid sea urchins, particularly Diadema and Echinothrix species, play important roles in maintaining reef resilience through grazing on benthic algae. However, the environmental factors influencing their abundance remain poorly understood, and comprehensive information on sea urchin assemblages is lacking for many reef regions, including Okinawa Island, Japan. In this study, we surveyed 21 shallow reef sites (1–4 m depth) around Okinawa Island to characterize sea urchin assemblages, quantify the densities of Diadema and Echinothrix, and examine their relationships with 16 benthic variables, including algae, corals, and substrate types. Six sea urchin genera (Diadema, Echinometra, Echinostrephus, Echinothrix, Heterocentrotus, and Stomopneustes) representing three families (Diadematidae, Echinometridae, and Stomopneustidae) were recorded. Assemblages were dominated by Echinometra and Echinostrephus, whereas Heterocentrotus and Stomopneustes were rare. Diadema and Echinothrix were observed at 13 and 14 sites, respectively, but both occurred at consistently low densities (mean ± SD ind. m⁻²: 0.0017 ± 0.0027 for Diadema; 0.0016 ± 0.0023 for Echinothrix). No significant associations were detected between the occurrence of these diadematid genera and the benthic variables, likely due to their low abundance. These results reveal a widespread scarcity of large diadematid sea urchins on Okinawa Island reefs, in contrast to many coral reef systems where they function as dominant grazers. The limited presence of these key herbivores may reduce grazing pressure on benthic algae and potentially constrain the resilience of coral reefs in Okinawa Island to future disturbances.
   
1. **Author Information**

	+ First author & corresponding author 
		+ Name: Dr. Yuting Vicky Lin
		+ Institution: Sesoko Marine Research Station, Tropical Biosphere Research Center, University of the Ryukyus, Okinawa 905-0227, Japan 
        + Email: vicky.linyuting@gmail.com
          
	+ Second author
		+ Name: Dr. Tanya Singh
		+ Institution: Sesoko Marine Research Station, Tropical Biosphere Research Center, University of the Ryukyus, Okinawa 905-0227, Japan 
 		
	+ Third author 
		+ Name: MSc. Lucas Yutaka Kimura
		+ Institution: Graduate School of Engineering and Science, University of the Ryukyus, Okinawa, 903-0213, Japan 
		
	+ Fourth author 
		+ Name: MSc. Rickdane Gomez
		+ Institution: Graduate School of Engineering and Science, University of the Ryukyus, Okinawa, 903-0213, Japan 
			
	+ Fifth author 
		+ Name: Dr. Takashi Nakamura
		+ Institution: Sesoko Marine Research Station, Tropical Biosphere Research Center, University of the Ryukyus, Okinawa 905-0227, Japan & Faculty of Science, University of the Ryukyus, Okinawa, 903-0213, Japan 

	+ Sixth author & corresponding author 
		+ Name: Dr. Yoko Nozawa
		+ Institution: Sesoko Marine Research Station, Tropical Biosphere Research Center, University of the Ryukyus, Okinawa 905-0227, Japan 
    + Email: nozaway@cs.u-ryukyu.ac.jp


2. **Date of data collection**: 2025

3. **Geographic location of data collection**: Okinawa Island, Japan

4. **Funding sources that supported the collection of the data**:  XXXX

5. **Recommended citation for this manuscript**:

Lin YV, Singh T, Kimura LY, Gomez R, Nakamura T, Nozawa Y (submitted to Regional Studies in Marine Science) Widespread scarcity of large herbivorous sea urchins on Okinawan reefs: implications for coral reef resilience

[Data and R script are also available through the GitHub repository XXX in order to replicate our analyses]


## DESCRIPTION OF THE DATA AND FILE STRUCTURE

### DATA & FILE OVERVIEW

1. **Description of dataset**

   These data were used to analyze the sea urchin community and their benthic habitat association in Okinawa Island, Japan

2. **File List**

  + File 1: Linetal_dataset_SiteInfo.csv: Coordinates and survey areas of 21 sites in Okinawa Island, Japan

  + File 2: Linetal_dataset_AllSeaUrchinData.csv: the count of sea urchin genus/species appearing across 21 sites in Okinawa Island, Japan

  + File 3: Linetal_dataset_BenthicCover.csv: annotated points of benthic genus/family variables across 21 sites in Okinawa Island, Japan

  + File 4: Linetal_dataset_Label.csv: the functional groups where the benthic genus/family variables were assigned to
 
  + File 5: Linetal_geoBoundaries-JPN-ADM0.shp: the file of the Okinawa Island map used to generate Figures 1 and 3

  + File 6: Linetal_geoBoundaries-JPN-ADM0.dbf: the file of the Okinawa Island map used to generate Figures 1 and 3

  + File 7: Linetal_geoBoundaries-JPN-ADM0.prj: the file of the Okinawa Island map used to generate Figures 1 and 3

  + File 8: Linetal_geoBoundaries-JPN-ADM0.shx: the file of the Okinawa Island map used to generate Figures 1 and 3


### METHODOLOGICAL INFORMATION

   A detailed description of data acquisition and processing can be found in the published manuscript in XXX
   

#### DATA-SPECIFIC INFORMATION
##### **Linetal_dataset_SiteInfo.csv**

1.  Number of variables/columns: 6
2.  Number of cases/rows: 22
3.  Missing data codes
    None
4.  Variable List
    *   Column A - Number
    *   Column B - Date
    *   Column C - Site
    *   Column D - Latitude
    *   Column E – Longitude
    *   Column F – Survey_length_m

5.  Descriptions
This file contains multiple site information, including the site number for each site in Figure 1, sampling date, site coordinates, and lengths of survey tracks (meters).

##### **Linetal_dataset_AllSeaUrchinData.csv**

1.  Number of variables/columns: 5
2.  Number of cases/rows: 185
3.  Missing data codes
    None
4.  Variable List
    *   Column A - Date
    *   Column B - Site
    *   Column C - Genus
    *   Column D - Species
    *   Column E – Number

5.  Descriptions
This file contains sea urchin count data across 21 sites in Okinawa Island, including surveying date, site, sea urchin genus and species (if identifiable), and the number (count) of sea urchins. 

##### **Linetal_dataset_BenthicCover.csv**

1.  Number of variables/columns: 95
2.  Number of cases/rows: 22
3.  Missing data codes
    None
4.  Variable List
    *   Column A - Site
    *   Column B - Acanthastrea_encrusting
    *   Column C - Acropora_arborescent
    *   Column D - Acropora_bushy
    *   Column E – Acropora_encrusting
    *   Column F – Acropora_tabular
    *   Column G – Astrea_Dipsastraea_Paramontastraea_encrusting
    *   Column H – Astrea_Dipsastraea_Paramontastraea_massive
    *   Column I – Astreopora_encrusting
    *   Column J – Astreopora_massive
    *   Column K – Caulastrea_massive
    *   Column L – Cyphastrea_encrusting
    *   Column M – Cyphastrea_massive
    *   Column N – Echinophyllia_encrusting
    *   Column O – Favites_Goniastrara_encrusting
    *   Column P – Favites_Goniastrara_massive
    *   Column Q – Fungiidae_massive
    *   Column R – Galaxea_encrusting
    *   Column S – Galaxea_massive
    *   Column T – Goniopora_encrusting
    *   Column U – Hydnophora_encrusting
    *   Column V – Hydnophora_massive
    *   Column W – Isopora_encrusting
    *   Column X – Leptastrea_encrusting
    *   Column Y – Lobophyllia_encrusting
    *   Column Z – Lobophyllia_massive
    *   Column AA – Millepora_bushy
    *   Column AB – Millepora_encrusting
    *   Column AC – Montipora_Porites_branching
    *   Column AD – Montipora_Porites_encrusting
    *   Column AE – Montipora_Porites_massive
    *   Column AF – Montipora_foliose
    *   Column AG – Pachyseris_encrusting
    *   Column AH – Pavona_columnar
    *   Column AI – Pavona_encrusting
    *   Column AJ – Pavona_foliose
    *   Column AK – Pectinia_encrusting
    *   Column AL – Platygyra_encrusting
    *   Column AM – Platygyra_massive
    *   Column AN – Pocillopora_bushy
    *   Column AO – Psammocora_bushy
    *   Column AP – Psammocora_columnar
    *   Column AQ – Psammocora_encrusting
    *   Column AR – Psammocora_massive
    *   Column AS – Symphyllia_encrusting
    *   Column AT – Turbinaria_encrusting
    *   Column AU – Briareum.Rhytisma_encrusting
    *   Column AV – Lobophytum.Sarcophyton_massive.digitate
    *   Column AW – Sinularia.Cladiella.Klyxum_digitate
    *   Column AX – Sponge_branching
    *   Column AY – Sponge_massive
    *   Column AZ – Sponge_encrusting
    *   Column BA – Sponge_repent_branching
    *   Column BB – Gravel.smallrubble_unstable_substrate
    *   Column BC – Rubble_unstable_substrate
    *   Column BD – Sand_unstable_substrate
    *   Column BE – Silt_unstable_substrate
    *   Column BF – Boulder_stable_substrate
    *   Column BG – Limestone_stable_substrate
    *   Column BH – Rock_stable_substrate
    *   Column BI – Actiniaria_other_life
    *   Column BJ – Asteroidea_other_life
    *   Column BK – Bivalvia_other_life
    *   Column BL – Crinoidae_other_life
    *   Column BM – Diadematidae_other_life
    *   Column BN – Hemicentrotus_other_life
    *   Column BO – Holothuria_spp
    *   Column BP – Palythoa_encrusting
    *   Column BQ – Other_life
    *   Column BR – Tape_TWS
    *   Column BS – Unknown_TWS
    *   Column BT – Actinotrichia_Amphiroa
    *   Column BU – Ahnfeltiopsis_Gracilaria
    *   Column BV – Articulated_coralline_algae
    *   Column BW – Asparagopsis_corticated_macrophyte
    *   Column BX – Caulerpa_spp
    *   Column BY – Ceratodictyon_spp
    *   Column BZ – Cladophora_sp
    *   Column CA – Cladosiphon_Chnoopora_Hormophysa
    *   Column CB – Colpomenia_spp
    *   Column CC – Codium_spp
    *   Column CD – Dictyota_corticated_foliose
    *   Column CE – Halimeda_articulated_calcareouseous
    *   Column CF – Hydroclathrus_Kallymenia
    *   Column CG – Hypnea_corticated_macrophyte
    *   Column CH – Lobophora_Padina_corticated_foliose
    *   Column CI – Rugulopteryx_Dictyopteris
    *   Column CJ – Sargassum_spp
    *   Column CK – Scytosiphonales_Chnoosporacea
    *   Column CL – Tricleocarpa_spp
    *   Column CM – Turbinaria_corticated_foliose
    *   Column CN – Valonia_corticated_foliose
    *   Column CO – Thalassia_hemprichii_seagrass
    *   Column CP – Turf
    *   Column CQ – Crustose_coralline_algae
  
5.  Descriptions
This file contains the annotated point data of 94 benthic groups derived from CoralNet.


##### **Linetal_dataset_Label.csv**

1.  Number of variables/columns: 3
2.  Number of cases/rows: 95
3.  Missing data codes
    None
4.  Variable List
    *   Column A - Major
    *   Column B - Morpho
    *   Column C - Label
      
5.  Descriptions
This file contains the functional groups, which are the 94 benthic groups assigned to.

##### **Linetal_geoBoundaries-JPN-ADM0.shp, .dbf, .prj, .shx**

1.  Geometry type: MULTIPOLYGON
2.  Spatial boundary: latitude - 24.04562 to 45.55724; longitude - 122.9339 to 153.9867
3.  Missing data codes
    None
4.  Spatial reference: WGS 84
5.  Descriptions
This shapefile contains spatial polygons within the specified spatial boundary, which is used for generating the map of our 21 sampling sites in Okinawa Island, Japan.
