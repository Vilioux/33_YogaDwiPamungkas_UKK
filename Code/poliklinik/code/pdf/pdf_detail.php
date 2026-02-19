<!DOCTYPE HTML>
<html>

<head>
    <title>PoliKlinik</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
</head>

<body>
    <center>
        <h2>LAPORAN DATA DETAIL</h2>
    </center>

    <?php
    
    $host = "localhost";
        $user = "root";
        $password = "";
        $database = "poliklinik";

        $connect = mysqli_connect($host, $user, $password, $database) or die(mysqli_error($connect));
        $sql = mysqli_query($connect,  "SELECT * FROM detail");

    ?>

    <table border="1" style="width: 100%">
        <tr>
            <th>Nomor Resep</th>
            <th>Kode Obat</th>
            <th>Dosis</th>
            <th>Jumlah Obat</th>
            <th>SubTotal</th>
        </tr>
        <?php
          $sql= mysqli_query($connect, "SELECT * FROM detail");
          while ($data = mysqli_fetch_assoc($sql)) {
        ?>
            <tr>
                <td><?php echo $data['NomorResep'];?></td>
                <td><?php echo $data['KodeObat']; ?></td>
                <td><?php echo $data['Dosis']; ?></td>
                <td><?php echo $data['Jumlah']; ?></td>
                <td><?php echo $data['SubTotal']; ?></td>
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


