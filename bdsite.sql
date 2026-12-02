-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';


CREATE SCHEMA IF NOT EXISTS `catalogo` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `catalogo` ;

CREATE TABLE IF NOT EXISTS `catalogo`.`cadastro` (
  `idCadastro` INT NOT NULL AUTO_INCREMENT,
  `Nome` VARCHAR(45) NOT NULL,
  `Email` VARCHAR(100) NOT NULL,
  `Senha` VARCHAR(200) NOT NULL,
  `Plano` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idCadastro`),
  UNIQUE INDEX `Email_UNIQUE` (`Email` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `catalogo`.`categoria` (
  `idCategoria` INT NOT NULL AUTO_INCREMENT,
  `Nome_categoria` VARCHAR(45) NOT NULL,
  `Descricao` VARCHAR(100) NULL DEFAULT NULL,
  PRIMARY KEY (`idCategoria`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `catalogo`.`filme` (
  `idFilme` INT NOT NULL AUTO_INCREMENT,
  `Titulo` VARCHAR(150) NOT NULL,
  `Tipo` ENUM('Filme', 'Série', 'Anime') NOT NULL DEFAULT 'Filme',
  `Sinopse` TEXT NOT NULL,
  `Classificacao` TINYINT UNSIGNED NOT NULL,
  `IMDb` DECIMAL(3,1) NOT NULL,
  `Data` DATE NOT NULL,
  `Diretor` VARCHAR(100) NOT NULL,
  `Trailer` VARCHAR(255) NULL DEFAULT NULL,
  `Capa` VARCHAR(500) NOT NULL,
  PRIMARY KEY (`idFilme`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `catalogo`.`filme_categoria` (
  `idFilme` INT NOT NULL,
  `idCategoria` INT NOT NULL,
  PRIMARY KEY (`idFilme`, `idCategoria`),
  INDEX `fk_Filme_categoria_Categoria1_idx` (`idCategoria` ASC) VISIBLE,
  CONSTRAINT `fk_Filme_categoria_Categoria1`
    FOREIGN KEY (`idCategoria`)
    REFERENCES `catalogo`.`categoria` (`idCategoria`)
    ON DELETE CASCADE,
  CONSTRAINT `fk_Filme_categoria_Filme1`
    FOREIGN KEY (`idFilme`)
    REFERENCES `catalogo`.`filme` (`idFilme`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `catalogo`.`perfil` (
  `idPerfil` INT NOT NULL AUTO_INCREMENT,
  `Nome` VARCHAR(45) NOT NULL,
  `Foto` VARCHAR(500) NOT NULL,
  `idCadastro` INT NOT NULL,
  PRIMARY KEY (`idPerfil`),
  INDEX `fk_Perfil_Cadastro_idx` (`idCadastro` ASC) VISIBLE,
  CONSTRAINT `fk_Perfil_Cadastro`
    FOREIGN KEY (`idCadastro`)
    REFERENCES `catalogo`.`cadastro` (`idCadastro`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `catalogo`.`perfil_categoria` (
  `idPerfil` INT NOT NULL,
  `idCategoria` INT NOT NULL,
  PRIMARY KEY (`idPerfil`, `idCategoria`),
  INDEX `fk_Perfil_categoria_Categoria1_idx` (`idCategoria` ASC) VISIBLE,
  CONSTRAINT `fk_Perfil_categoria_Categoria1`
    FOREIGN KEY (`idCategoria`)
    REFERENCES `catalogo`.`categoria` (`idCategoria`)
    ON DELETE CASCADE,
  CONSTRAINT `fk_Perfil_categoria_Perfil1`
    FOREIGN KEY (`idPerfil`)
    REFERENCES `catalogo`.`perfil` (`idPerfil`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;