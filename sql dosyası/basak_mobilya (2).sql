-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1:3306
-- Üretim Zamanı: 07 Tem 2025, 14:00:50
-- Sunucu sürümü: 5.7.36
-- PHP Sürümü: 7.4.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `basak_mobilya`
--

DELIMITER $$
--
-- Yordamlar
--
DROP PROCEDURE IF EXISTS `birim_maliyet`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `birim_maliyet` ()  SELECT malzemeler.malzeme_ad,round(SUM(satin_alma.t_maliyet)/SUM(satin_alma.adet),2)
FROM satin_alma,malzemeler,kategori
WHERE satin_alma.malzeme_id = malzemeler.malzeme_id
AND malzemeler.kategori_id = kategori.kategori_id
AND kategori.kategori_ad = "plaka"
GROUP BY malzemeler.malzeme_id$$

DROP PROCEDURE IF EXISTS `kalan_depolama_sayisi`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `kalan_depolama_sayisi` ()  SELECT 100 - sum(satin_alma.adet) as toplam
FROM satin_alma,malzemeler,kategori
WHERE satin_alma.malzeme_id = malzemeler.malzeme_id
AND kategori.kategori_id = malzemeler.kategori_id
AND kategori.kategori_ad = "plaka"$$

DROP PROCEDURE IF EXISTS `siparis_bitis_tarih`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `siparis_bitis_tarih` ()  UPDATE siparis
SET siparis.bitis_tarih = now()$$

DROP PROCEDURE IF EXISTS `toplam_stok_deger`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `toplam_stok_deger` ()  SELECT (SELECT SUM(satin_alma.t_maliyet)/ SUM(satin_alma.adet) FROM satin_alma GROUP BY satin_alma.malzeme_id)
FROM malzemeler,satin_alma
WHERE malzemeler.malzeme_id = satin_alma.malzeme_id
GROUP BY malzemeler.malzeme_id$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `calisan`
--

DROP TABLE IF EXISTS `calisan`;
CREATE TABLE IF NOT EXISTS `calisan` (
  `calisan_id` int(11) NOT NULL AUTO_INCREMENT,
  `tc_no` varchar(11) COLLATE utf8mb4_turkish_ci NOT NULL,
  `calisan_ad` varchar(64) COLLATE utf8mb4_turkish_ci NOT NULL,
  `calisan_soyad` varchar(64) COLLATE utf8mb4_turkish_ci NOT NULL,
  `iletisim` varchar(10) COLLATE utf8mb4_turkish_ci NOT NULL,
  `gun_sayisi` int(11) DEFAULT NULL,
  PRIMARY KEY (`calisan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `calisan`
--

INSERT INTO `calisan` (`calisan_id`, `tc_no`, `calisan_ad`, `calisan_soyad`, `iletisim`, `gun_sayisi`) VALUES
(1, '10000000000', 'Ahmet', 'Yanık', '1111111111', 5),
(2, '20000000000', 'Mustafa', 'Emin', '2222222222', 7);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kategori`
--

DROP TABLE IF EXISTS `kategori`;
CREATE TABLE IF NOT EXISTS `kategori` (
  `kategori_id` int(11) NOT NULL,
  `kategori_ad` varchar(32) COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`kategori_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `kategori`
--

INSERT INTO `kategori` (`kategori_id`, `kategori_ad`) VALUES
(1, 'vida'),
(2, 'kulp'),
(3, 'menteşe'),
(4, 'plaka'),
(5, 'ayak'),
(6, 'dübel'),
(7, 'askı');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `malzemeler`
--

DROP TABLE IF EXISTS `malzemeler`;
CREATE TABLE IF NOT EXISTS `malzemeler` (
  `malzeme_id` int(11) NOT NULL,
  `malzeme_ad` varchar(64) COLLATE utf8mb4_turkish_ci NOT NULL,
  `kategori_id` int(11) NOT NULL,
  `renk_id` int(11) NOT NULL,
  `yapi_id` int(11) NOT NULL,
  `stok_adet` int(11) NOT NULL,
  PRIMARY KEY (`malzeme_id`),
  KEY `renk_id` (`renk_id`),
  KEY `kategori_id` (`kategori_id`),
  KEY `yapi_id` (`yapi_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `malzemeler`
--

INSERT INTO `malzemeler` (`malzeme_id`, `malzeme_ad`, `kategori_id`, `renk_id`, `yapi_id`, `stok_adet`) VALUES
(1, '4x18 vida', 1, 8, 7, 1),
(2, '4x20 vida', 1, 8, 7, 0),
(3, '4x30 vida', 1, 8, 7, 0),
(4, '4x50 vida', 1, 8, 7, 0),
(5, '3x18 vida', 1, 8, 7, 0),
(6, '3x20 vida', 1, 8, 7, 0),
(7, '3x30 vida', 1, 8, 7, 43),
(8, '3x50 vida', 1, 8, 7, -1),
(9, 'arkalık vidası', 1, 8, 7, 0),
(10, '6x80 vida', 1, 8, 7, 0),
(11, 'porselen kulp', 2, 1, 1, 0),
(12, 'ahşap kulp', 2, 7, 2, 10),
(13, 'alüminyum kulp', 2, 8, 3, 0),
(14, 'metal kulp', 2, 8, 4, 0),
(15, 'frenli menteşe', 3, 8, 7, 100),
(16, 'frensiz menteşe', 3, 8, 7, 0),
(17, 'beyaz mdf', 4, 1, 2, 15),
(18, 'siyah mdf', 4, 2, 2, 4),
(19, 'kum beji mdf', 4, 3, 2, 20),
(20, 'kiremit mdf', 4, 5, 2, 10),
(21, 'antrasit mdf', 4, 6, 2, 15),
(22, 'ahşap mdf', 4, 7, 2, 5),
(23, 'alüminyum masa ayağı', 5, 8, 3, 0),
(24, 'metal masa ayağı', 5, 8, 4, 0),
(25, 'krom masa ayağı', 5, 8, 5, 0),
(26, 'alüminyum dolap ayağı', 5, 8, 3, 0),
(27, 'metal dolap ayağı', 5, 8, 4, 0),
(28, 'krom dolap ayağı', 5, 8, 5, 0),
(29, '6mm plastik dübel', 6, 8, 6, 0),
(30, '7mm plastik dübel', 6, 8, 6, 0),
(31, '8mm plastik dübel', 6, 8, 6, 0),
(32, '10mm plastik dübel', 6, 8, 6, 0),
(33, '6mm çelik dübel', 6, 8, 7, 0),
(34, '7mm çelik dübel', 6, 8, 7, 0),
(35, '8mm çelik dübel', 6, 8, 7, 0),
(36, '10mm çelik dübel', 6, 8, 7, 0),
(37, 'plastik vestiyer askısı', 7, 8, 6, 0),
(38, 'krom vestiyer askısı', 7, 8, 5, 0),
(39, 'mat siyah vestiyer askısı', 7, 2, 6, 4);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `renk`
--

DROP TABLE IF EXISTS `renk`;
CREATE TABLE IF NOT EXISTS `renk` (
  `renk_id` int(11) NOT NULL,
  `renk_ad` varchar(32) COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`renk_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `renk`
--

INSERT INTO `renk` (`renk_id`, `renk_ad`) VALUES
(1, 'beyaz'),
(2, 'siyah'),
(3, 'kum beji'),
(4, 'krem'),
(5, 'kiremit'),
(6, 'antrasit'),
(7, 'kahverengi'),
(8, 'standart');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `satin_alma`
--

DROP TABLE IF EXISTS `satin_alma`;
CREATE TABLE IF NOT EXISTS `satin_alma` (
  `islem_id` int(11) NOT NULL AUTO_INCREMENT,
  `malzeme_id` int(11) NOT NULL,
  `adet` int(11) NOT NULL,
  `t_maliyet` int(11) NOT NULL,
  `b_maliyet` float(6,1) DEFAULT '0.0',
  `tedarikci_id` int(11) NOT NULL,
  `tarih` date DEFAULT NULL,
  PRIMARY KEY (`islem_id`),
  KEY `urun_id` (`malzeme_id`),
  KEY `tedarikci_id` (`tedarikci_id`),
  KEY `malzeme_id` (`malzeme_id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `satin_alma`
--

INSERT INTO `satin_alma` (`islem_id`, `malzeme_id`, `adet`, `t_maliyet`, `b_maliyet`, `tedarikci_id`, `tarih`) VALUES
(25, 17, 10, 6000, 600.0, 3, '2023-12-19'),
(26, 18, 4, 3000, 750.0, 1, '2023-12-19'),
(27, 19, 20, 10000, 500.0, 1, '2023-12-19'),
(28, 20, 10, 3500, 350.0, 1, '2023-12-19'),
(30, 21, 15, 9750, 650.0, 1, '2023-12-19'),
(31, 12, 10, 200, 20.0, 2, '2023-12-19'),
(32, 39, 4, 1000, 250.0, 4, '2023-12-19'),
(33, 7, 100, 500, 5.0, 5, '2023-12-19'),
(34, 15, 100, 10000, 100.0, 2, '2023-12-19'),
(35, 22, 5, 2500, 500.0, 4, '2023-12-19'),
(36, 17, 5, 2500, 500.0, 1, '2023-12-19');

--
-- Tetikleyiciler `satin_alma`
--
DROP TRIGGER IF EXISTS `birim_maliyet_degistir`;
DELIMITER $$
CREATE TRIGGER `birim_maliyet_degistir` BEFORE UPDATE ON `satin_alma` FOR EACH ROW SET new.b_maliyet = (new.t_maliyet / new.adet)
$$
DELIMITER ;
DROP TRIGGER IF EXISTS `birim_maliyet_ekleme`;
DELIMITER $$
CREATE TRIGGER `birim_maliyet_ekleme` BEFORE INSERT ON `satin_alma` FOR EACH ROW SET new.b_maliyet = (new.t_maliyet / new.adet)
$$
DELIMITER ;
DROP TRIGGER IF EXISTS `stok_kontrol_cikar`;
DELIMITER $$
CREATE TRIGGER `stok_kontrol_cikar` BEFORE DELETE ON `satin_alma` FOR EACH ROW UPDATE malzemeler
SET malzemeler.stok_adet = malzemeler.stok_adet - old.adet
WHERE malzemeler.malzeme_id = old.malzeme_id
$$
DELIMITER ;
DROP TRIGGER IF EXISTS `stok_kontrol_degisik`;
DELIMITER $$
CREATE TRIGGER `stok_kontrol_degisik` AFTER UPDATE ON `satin_alma` FOR EACH ROW UPDATE malzemeler
SET malzemeler.stok_adet = (malzemeler.stok_adet - old.adet) + new.adet
WHERE malzemeler.malzeme_id = new.malzeme_id
$$
DELIMITER ;
DROP TRIGGER IF EXISTS `stok_kontrol_ekle`;
DELIMITER $$
CREATE TRIGGER `stok_kontrol_ekle` AFTER INSERT ON `satin_alma` FOR EACH ROW UPDATE malzemeler 
SET malzemeler.stok_adet = new.adet + malzemeler.stok_adet
WHERE malzemeler.malzeme_id = new.malzeme_id
$$
DELIMITER ;
DROP TRIGGER IF EXISTS `tarih_ekleme`;
DELIMITER $$
CREATE TRIGGER `tarih_ekleme` BEFORE INSERT ON `satin_alma` FOR EACH ROW SET new.tarih = now()
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `siparis`
--

DROP TABLE IF EXISTS `siparis`;
CREATE TABLE IF NOT EXISTS `siparis` (
  `siparis_id` int(11) NOT NULL AUTO_INCREMENT,
  `calisan_id` int(11) NOT NULL,
  `baslama_tarih` date NOT NULL,
  `bitis_tarih` date DEFAULT NULL,
  `gun` int(11) DEFAULT NULL,
  PRIMARY KEY (`siparis_id`),
  KEY `calisan_id` (`calisan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tetikleyiciler `siparis`
--
DROP TRIGGER IF EXISTS `calisilan_gun`;
DELIMITER $$
CREATE TRIGGER `calisilan_gun` BEFORE UPDATE ON `siparis` FOR EACH ROW SET new.gun = extract(day FROM new.bitis_tarih) - extract(day FROM new.baslama_tarih) + 1
$$
DELIMITER ;
DROP TRIGGER IF EXISTS `oto_tarih`;
DELIMITER $$
CREATE TRIGGER `oto_tarih` BEFORE INSERT ON `siparis` FOR EACH ROW set new.baslama_tarih = now()
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `siparis_malz`
--

DROP TABLE IF EXISTS `siparis_malz`;
CREATE TABLE IF NOT EXISTS `siparis_malz` (
  `siparis_id` int(11) NOT NULL,
  `malzeme_id` int(11) NOT NULL,
  `kullanilan_adet` int(11) NOT NULL,
  KEY `siparis_id` (`siparis_id`),
  KEY `malzeme_id` (`malzeme_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tedarikci`
--

DROP TABLE IF EXISTS `tedarikci`;
CREATE TABLE IF NOT EXISTS `tedarikci` (
  `tedarikci_id` int(11) NOT NULL AUTO_INCREMENT,
  `tedarikci_ad` varchar(32) COLLATE utf8mb4_turkish_ci NOT NULL,
  `iletisim` varchar(10) COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`tedarikci_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `tedarikci`
--

INSERT INTO `tedarikci` (`tedarikci_id`, `tedarikci_ad`, `iletisim`) VALUES
(1, 'Çetinmak Hırdavat', '1111111111'),
(2, 'Sel Orman Ürünleri', '2222222222'),
(3, 'Yılmaz Yapı Market', '3333333333'),
(4, 'Altınel Orman Ürünleri', '4444444444'),
(5, 'Mustafa Holding', '5335043538');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yapi`
--

DROP TABLE IF EXISTS `yapi`;
CREATE TABLE IF NOT EXISTS `yapi` (
  `yapi_id` int(11) NOT NULL,
  `yapi_ad` varchar(32) COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`yapi_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `yapi`
--

INSERT INTO `yapi` (`yapi_id`, `yapi_ad`) VALUES
(1, 'porselen'),
(2, 'ahşap'),
(3, 'alüminyum'),
(4, 'metal'),
(5, 'krom'),
(6, 'plastik'),
(7, 'çelik');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yonetici`
--

DROP TABLE IF EXISTS `yonetici`;
CREATE TABLE IF NOT EXISTS `yonetici` (
  `yonetici_id` int(11) NOT NULL,
  `yonetici_ad` varchar(64) COLLATE utf8mb4_turkish_ci NOT NULL,
  `yonetici_sifre` varchar(64) COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`yonetici_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `yonetici`
--

INSERT INTO `yonetici` (`yonetici_id`, `yonetici_ad`, `yonetici_sifre`) VALUES
(1, 'orhan', '1234'),
(2, 'mustafa', '1907'),
(3, 'ahmet', '1231');

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `malzemeler`
--
ALTER TABLE `malzemeler`
  ADD CONSTRAINT `kategori` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`kategori_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `renk` FOREIGN KEY (`renk_id`) REFERENCES `renk` (`renk_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `yapi` FOREIGN KEY (`yapi_id`) REFERENCES `yapi` (`yapi_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `satin_alma`
--
ALTER TABLE `satin_alma`
  ADD CONSTRAINT `malzeme` FOREIGN KEY (`malzeme_id`) REFERENCES `malzemeler` (`malzeme_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tedarikci` FOREIGN KEY (`tedarikci_id`) REFERENCES `tedarikci` (`tedarikci_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `siparis`
--
ALTER TABLE `siparis`
  ADD CONSTRAINT `calisan` FOREIGN KEY (`calisan_id`) REFERENCES `calisan` (`calisan_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `siparis_malz`
--
ALTER TABLE `siparis_malz`
  ADD CONSTRAINT `malz` FOREIGN KEY (`malzeme_id`) REFERENCES `malzemeler` (`malzeme_id`),
  ADD CONSTRAINT `siparis` FOREIGN KEY (`siparis_id`) REFERENCES `siparis` (`siparis_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
