<?php
include "../../../../koneksi.php";
$KodePasien = $_POST['KodePasien'];
$NamaPasien = $_POST['NamaPasien'];
$AlamatPasien = $_POST['AlamatPasien'];
$GenderPasien = $_POST['GenderPasien'];
$TglLahirPasien = $_POST['TglLahirPasien'];
$UmurPasien = $_POST['UmurPasien'];
$TeleponPasien = $_POST['TeleponPasien'];
$TglRegPasien = $_POST['TglRegPasien'];

$updatePasien = "UPDATE pasien set KodePasien='$KodePasien' , NamaPasien='$NamaPasien', AlamatPasien='$AlamatPasien' , GenderPasien='$GenderPasien' , TglLahirPasien='$TglLahirPasien' , UmurPasien='$UmurPasien' , TeleponPasien='$TeleponPasien' , TglRegPasien='$TglRegPasien' where KodePasien='$KodePasien'";

$updatePasien_query = mysqli_query($connect,$updatePasien);

if ($updatePasien_query)
{
	header('location:../../../../halaman_utama.php?tabel_pasien=$tabel_pasien');
}
else
{
	echo "Update gagal dijalankan";
}

?>