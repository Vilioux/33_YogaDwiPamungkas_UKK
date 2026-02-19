<!DOCTYPE HTML>
<html>

<head>
    <title>PoliKlinik</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
</head>

<body>
    <center>
        <h2>LAPORAN DATA DOKTER</h2>
    </center>

    <?php
    
    $host = "localhost";
        $user = "root";
        $password = "";
        $database = "poliklinik";

        $connect = mysqli_connect($host, $user, $password, $database) or die(mysqli_error($connect));
        $sql = mysqli_query($connect,  "SELECT * FROM dokter");

    ?>

    <table border="1" style="width: 100%">
        <tr>
            <th>Kode Dokter</th>
            <th>Nama</th>
            <th>Spesialis</th>
            <th>Alamat</th>
            <th>Telepon</th>
            <th>Tarif</th>
            <th>Kode Poli</th>
        </tr>
        <?php
          $sql= mysqli_query($connect, "SELECT * FROM dokter");
          while ($data = mysqli_fetch_assoc($sql)) {
        ?>
            <tr>
                <td><?php echo $data['KodeDokter'];?></td>
                <td><?php echo $data['NamaDokter']; ?></td>
                <td><?php echo $data['Spesialis']; ?></td>
                <td><?php echo $data['AlamatDokter']; ?></td>
                <td><?php echo $data['TeleponDokter']; ?></td>
                <td><?php echo $data['Tarif']; ?></td>
                <td><?php echo $data['KodePoli']; ?></td>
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


