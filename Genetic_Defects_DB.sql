-- Create the database
CREATE DATABASE Genetic_Defects_DB;
USE Genetic_Defects_DB;

-- Table for organisms
CREATE TABLE Organisms (
    OrganismID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Taxonomy VARCHAR(255) NOT NULL,
    UNIQUE(Name)
) ENGINE=InnoDB;

-- Table for genes
CREATE TABLE Genes (
    GeneID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    OrganismID INT NOT NULL,
    Chromosome VARCHAR(50),
    StartPosition INT,
    EndPosition INT,
    Functions VARCHAR(255),
    FOREIGN KEY (OrganismID) REFERENCES Organisms(OrganismID) ON DELETE CASCADE,
    UNIQUE(Name, OrganismID)
) ENGINE=InnoDB;

-- Table for genetic variants
CREATE TABLE GeneticVariants (
    VariantID INT AUTO_INCREMENT PRIMARY KEY,
    GeneID INT NOT NULL,
    VariantType ENUM('SNP', 'Insertion', 'Deletion', 'Duplication', 'Inversion') NOT NULL,
    Description TEXT,
    ClinicalSignificance ENUM('Pathogenic', 'Likely Pathogenic', 'Benign', 'Uncertain Significance') NOT NULL,
    FOREIGN KEY (GeneID) REFERENCES Genes(GeneID) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Table for diseases
CREATE TABLE Diseases (
    DiseaseID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Description TEXT NOT NULL,
    UNIQUE(Name)
) ENGINE=InnoDB;

-- Linking table for genes and diseases
CREATE TABLE GeneDiseases (
    GeneID INT NOT NULL,
    DiseaseID INT NOT NULL,
    Evidence TEXT,
    FOREIGN KEY (GeneID) REFERENCES Genes(GeneID) ON DELETE CASCADE,
    FOREIGN KEY (DiseaseID) REFERENCES Diseases(DiseaseID) ON DELETE CASCADE,
    PRIMARY KEY (GeneID, DiseaseID)
) ENGINE=InnoDB;

-- Linking table for genetic variants and diseases
CREATE TABLE VariantDiseases (
    VariantID INT NOT NULL,
    DiseaseID INT NOT NULL,
    Evidence TEXT,
    FOREIGN KEY (VariantID) REFERENCES GeneticVariants(VariantID) ON DELETE CASCADE,
    FOREIGN KEY (DiseaseID) REFERENCES Diseases(DiseaseID) ON DELETE CASCADE,
    PRIMARY KEY (VariantID, DiseaseID)
) ENGINE=InnoDB;

-- Table for pathways
CREATE TABLE Pathways (
    PathwayID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Description TEXT NOT NULL,
    UNIQUE(Name)
) ENGINE=InnoDB;

-- Linking table for genes and pathways
CREATE TABLE GenePathways (
    GeneID INT NOT NULL,
    PathwayID INT NOT NULL,
    Evidence TEXT,
    FOREIGN KEY (GeneID) REFERENCES Genes(GeneID) ON DELETE CASCADE,
    FOREIGN KEY (PathwayID) REFERENCES Pathways(PathwayID) ON DELETE CASCADE,
    PRIMARY KEY (GeneID, PathwayID)
) ENGINE=InnoDB;

-- Insert organisms
INSERT INTO Organisms (Name, Taxonomy) VALUES
('Homo sapiens', 'Eukaryota; Metazoa; Chordata; Mammalia; Primates'),
('Mus musculus', 'Eukaryota; Metazoa; Chordata; Mammalia; Rodentia');

-- Insert genes
INSERT INTO Genes (Name, OrganismID, Chromosome, StartPosition, EndPosition, Functions) VALUES
('BRCA1', 1, '17', 43044295, 43170245, 'DNA repair associated with breast cancer'),
('TP53', 1, '17', 7571720, 7590863, 'Tumor suppressor gene'),
('CFTR', 1, '7', 117120016, 117308718, 'Cystic fibrosis transmembrane conductance regulator');

-- Insert genetic variants
INSERT INTO GeneticVariants (GeneID, VariantType, Description, ClinicalSignificance) VALUES
(1, 'SNP', 'Single nucleotide polymorphism linked to breast cancer', 'Pathogenic'),
(2, 'Deletion', 'Loss of function mutation in TP53', 'Pathogenic'),
(3, 'Insertion', 'Insertion mutation affecting CFTR function', 'Likely Pathogenic');

-- Insert diseases
INSERT INTO Diseases (Name, Description) VALUES
('Breast Cancer', 'A malignant tumor that starts in the cells of the breast.'),
('Cystic Fibrosis', 'A genetic disorder affecting the lungs and digestive system.'),
('Li-Fraumeni Syndrome', 'A hereditary cancer predisposition syndrome.');

-- Link genes to diseases
INSERT INTO GeneDiseases (GeneID, DiseaseID, Evidence) VALUES
(1, 1, 'Well-established in literature'),
(2, 3, 'Documented TP53 mutations in Li-Fraumeni Syndrome'),
(3, 2, 'CFTR mutations cause cystic fibrosis');

-- Link genetic variants to diseases
INSERT INTO VariantDiseases (VariantID, DiseaseID, Evidence) VALUES
(1, 1, 'ClinVar: Pathogenic SNP in BRCA1'),
(2, 3, 'Loss of function mutation in TP53'),
(3, 2, 'Insertion mutation in CFTR associated with cystic fibrosis');

-- Insert pathways
INSERT INTO Pathways (Name, Description) VALUES
('DNA Damage Response', 'A pathway involved in detecting and repairing DNA damage.'),
('Cystic Fibrosis Pathway', 'A pathway describing molecular mechanisms of CFTR dysfunction.');

-- Link genes to pathways
INSERT INTO GenePathways (GeneID, PathwayID, Evidence) VALUES
(1, 1, 'BRCA1 is a key player in DNA damage response'),
(3, 2, 'CFTR mutations disrupt ion transport in cystic fibrosis');