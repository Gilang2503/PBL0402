% include('header.tpl')
<body>
<div class="container-fluid">

    <div class="row">
        <div class="col-md-12">
            <h1>{{appType}} | Car Project</h1>
            <h3>Demo:
                <a href="/createcar">Create</a> /
                <a href="/readcar">Read</a> /
                <a href="/updatecar">Update</a> /
                <a href="/deletecar">Delete</a> /
                <a href="/searchcar">Search</a>
            </h3>
        </div>
    </div>

    <br>

    <div class="row">
        <div class="col-md-12">
            <h4>Delete Car Data</h4>

            <form role="form" action="/deletecarsave" method="POST" style="max-width:300px;">
                <div class="form-group">
                    <label>ID Mobil</label>
                    <input type="number" class="form-control" name="carId" required>
                </div>

                <button type="submit" class="btn btn-danger">Delete</button>
            </form>

        </div>
    </div>

</div>
</body>
% include('footer.tpl')
