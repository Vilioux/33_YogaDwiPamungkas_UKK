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
        $sql = mysqli_query($connect,  "SELECT * FROM pasien");

    ?>

    <table border="1" style="width: 100%">
        <tr>
            <th>Kode Pasien</th>
            <th>Nama</th>
            <th>Alamat</th>
            <th>Kelamin</th>
            <th>Tanggal Lahir</th>
            <th>Umur</th>
            <th>Telepon</th>
            <th>Tanggal Registrasi</th>
        </tr>
        <?php
          $sql= mysqli_query($connect, "SELECT * FROM pasien");
          while ($data = mysqli_fetch_assoc($sql)) {
        ?>
            <tr>
                <td><?php echo $data['KodePasien'];?></td>
                <td><?php echo $data['NamaPasien']; ?></td>
                <td><?php echo $data['AlamatPasien']; ?></td>
                <td><?php echo $data['GenderPasien']; ?></td>
                <td><?php echo $data['TglLahirPasien']; ?></td>
                <td><?php echo $data['UmurPasien']; ?></td>
                <td><?php echo $data['TeleponPasien']; ?></td>
                <td><?php echo $data['TglRegPasien']; ?></td>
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


