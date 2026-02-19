<!DOCTYPE HTML>
<html>

<head>
    <title>PoliKlinik</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
</head>

<body>
    <center>
        <h2>LAPORAN DATA POLI</h2>
    </center>

    <?php
    
    $host = "localhost";
        $user = "root";
        $password = "";
        $database = "poliklinik";

        $connect = mysqli_connect($host, $user, $password, $database) or die(mysqli_error($connect));
        $sql = mysqli_query($connect,  "SELECT * FROM useradmin");

    ?>

    <table border="1" style="width: 100%">
        <tr>
            <th>ID User</th>
            <th>Nama</th>
            <th>Jenis Kelamin</th>
            <th>Alamat</th>
            <th>Nomor Telepon</th>
            <th>Username</th>
            <th>Password</th>
            <th>Level</th>
            
        </tr>
        <?php
          $sql= mysqli_query($connect, "SELECT * FROM useradmin");
          while ($data = mysqli_fetch_assoc($sql)) {
        ?>
            <tr>
                <td><?php echo $data['IdUser']; ?></td>
                <td><?php echo $data['Nama']; ?></td>
                <td><?php echo $data['JenisKelamin']; ?></td>
                <td><?php echo $data['Alamat']; ?></td>
                <td><?php echo $data['NoTelp']; ?></td>
                <td><?php echo $data['Username']; ?></td>
                <td><?php echo $data['Password']; ?></td>
                <td><?php echo $data['Level']; ?></td>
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


