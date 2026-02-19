<?php
include "../../../koneksi.php";
$KodePasien = $_POST['KodePasien'];
$NamaPasien = $_POST['NamaPasien'];
$AlamatPasien = $_POST['AlamatPasien'];
$GenderPasien = $_POST['GenderPasien'];
$TglLahirPasien = $_POST['TglLahirPasien'];
$UmurPasien = $_POST['UmurPasien'];
$TeleponPasien = $_POST['TeleponPasien'];
$TglRegPasien = $_POST['TglRegPasien'];

$insertPasien = "INSERT INTO pasien values ('$KodePasien','$NamaPasien','$AlamatPasien','$GenderPasien','$TglLahirPasien','$UmurPasien','$TeleponPasien','$TglRegPasien')";

$insertPasien_query = mysqli_query($connect,$insertPasien);

if ($insertPasien_query)
{
	header('location:../../../halaman_utama.php?tabel_pasien=$tabel_pasien');
}
else
{
	echo "Insert gagal dijalankan";
}

?>