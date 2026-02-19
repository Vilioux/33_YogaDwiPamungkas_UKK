<?php
include "../../../koneksi.php";
$NomorResep = $_POST['NomorResep'];
$KodeObat = $_POST['KodeObat'];
$Dosis = $_POST['Dosis'];
$Jumlah = $_POST['Jumlah'];
$sql = "select StokObat from obat where KodeObat='$KodeObat'";
$result = mysqli_query($connect, $sql);
$row = mysqli_fetch_assoc($result);
$StokObat = $row['StokObat'];

if ($Jumlah > $StokObat){
	echo "Jumlah Obat Pada Resep Melebihi Stok Obat";
} else {

	$cariharga = "select HargaObat from `obat` where KodeObat='$KodeObat'";
	$cariharga_sql = mysqli_query($connect,$cariharga);
	
	$HargaObat = $_POST['HargaObat'];
	while ($isi = mysqli_fetch_array($cariharga_sql))
	{
		$HargaObat = $isi['HargaObat'];
	}
	$SubTotal = $HargaObat*$Jumlah;	

$insertDetail = "INSERT INTO detail(NomorResep,KodeObat,Dosis,Jumlah,SubTotal) values ('$NomorResep','$KodeObat','$Dosis','$Jumlah','$SubTotal')";

$insertDetail_query = mysqli_query($connect,$insertDetail);

if ($insertDetail_query)
{
	header('location:../../../halaman_utama.php?tabel_detail=$tabel_detail');
}
else
{
	echo "Insert gagal dijalankan";
}
}
?>