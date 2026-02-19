<!DOCTYPE HTML>
<html>

<head>
    <title>PoliKlinik</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
</head>

<body>
    <center>
        <h2>LAPORAN DATA RESEP</h2>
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
            <th>Nomor Daftar</th>
            <th>Waktu Daftar</th>
            <th>Kode Pasien</th>
            <th>Kode Dokter</th>
        </tr>
        <?php
          $sql= mysqli_query($connect, "SELECT * FROM pendaftaran");
          while ($data = mysqli_fetch_assoc($sql)) {
        ?>
            <tr>
                <td><?php echo $data['NoDaftar'];?></td>
                <td><?php echo $data['WaktuDaftar']; ?></td>
                <td><?php echo $data['KodePasien']; ?></td>
                <td><?php echo $data['KodeDokter']; ?></td>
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


