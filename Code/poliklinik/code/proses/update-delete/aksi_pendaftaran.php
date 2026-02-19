<body>
<?php
$host = "localhost";
$user = "root";
$password = "";
$database = "poliklinik";

$connect = mysqli_connect($host,$user,$password,$database) or die (mysqli_error($connect));
//mysql_select_db($database) or die (mysql_error());

$NoDaftar = $_POST['NoDaftar'];

$delete_pendaftaran = "DELETE from pendaftaran where NoDaftar='$NoDaftar'";

	$delete_pendaftaran_query = mysqli_query($connect,$delete_pendaftaran);

	if ($delete_pendaftaran_query)
	{
		header("location:halaman_utama.php?tabel_pendaftaran=$tabel_pendaftaran");
	}
	else
	{
		echo "Delete gagal dijalankan";
	}
?>