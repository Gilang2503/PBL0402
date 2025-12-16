% include('header.tpl')
<body>
<div class="container-fluid">

    <div class="row">
        <div class="col-md-12">
            <h1>{{appType}} | Car Project</h1>
            <h3>
                Demo:
                <a href="/createcar">Create</a> /
                <a href="/readcar">Read</a> /
                <a href="/updatecar">Update</a> /
                <a href="/deletecar">Delete</a> /
                <a href="/searchcar">Search</a>
            </h3>
        </div>
    </div>

    <div class="row mt-3">
        <div class="col-md-6">

            <h4>Update Car Data</h4>

            <form method="POST" action="/updatecar" style="max-width:400px;">

                <div class="mb-3">
                    <label for="carId" class="form-label">ID Mobil :</label>
                    <input type="number" id="carId" name="carId" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label for="carName" class="form-label">Nama Mobil :</label>
                    <input type="text" id="carName" name="carName" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label for="carBrand" class="form-label">Brand Mobil :</label>
                    <input type="text" id="carBrand" name="carBrand" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label for="carModel" class="form-label">Model Mobil :</label>
                    <input type="text" id="carModel" name="carModel" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label for="carPrice" class="form-label">Harga Mobil :</label>
                    <input type="text" id="carPrice" name="carPrice" class="form-control" required>
                </div>

                <button type="submit" class="btn btn-warning">Update Car</button>
            </form>

            % if message:
                <div class="alert alert-info mt-3">
                    {{message}}
                </div>
            % end

        </div>
    </div>

</div>
</body>
% include('footer.tpl')