<!DOCTYPE HTML>
<html>

<head>
    <title>PoliKlinik</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
</head>

<body>
    <center>
        <h2>LAPORAN DATA PASIEN</h2>
    </center>

    <?php
    
    $host = "localhost";
        $user = "root";
        $password = "";
        $database = "poliklinik";

        $connect = mysqli_connect($host, $user, $password, $database) or die(mysqli_error($connect));
    ?>

    <table border="1" style="width: 100%">
        <tr>
            <th>Kode Obat</th>
            <th>Nama Obat</th>
            <th>Jenis Obat</th>
            <th>Kategori</th>
            <th>Harga Obat</th>
            <th>Stok Obat</th>
        </tr>
        <?php
          $sql= mysqli_query($connect, "SELECT * FROM obat");
          while ($data = mysqli_fetch_assoc($sql)) {
        ?>
            <tr>
                <td><?php echo $data['KodeObat'];?></td>
                <td><?php echo $data['NamaObat']; ?></td>
                <td><?php echo $data['JenisObat']; ?></td>
                <td><?php echo $data['Kategori']; ?></td>
                <td><?php echo $data['HargaObat']; ?></td>
                <td><?php echo $data['StokObat']; ?></td>
            </tr>
        <?php
        
        }
        ?>

    </table>
    <script>
        window.print();
    </script>
</body>

</html>


