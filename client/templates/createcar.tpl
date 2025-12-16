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
            <h4>Create Car Data</h4>

            <form role="form" action="/createcarsave" method="POST">
                <div class="form-group">
                    <label>Name</label>
                    <input type="text" class="form-control" name="carName">
                </div>

                <div class="form-group">
                    <label>Brand</label>
                    <input type="text" class="form-control" name="carBrand">
                </div>

                <div class="form-group">
                    <label>Model</label>
                    <input type="text" class="form-control" name="carModel">
                </div>

                <div class="form-group">
                    <label>Price</label>
                    <input type="text" class="form-control" name="carPrice">
                </div>

                <button type="submit" class="btn btn-primary">Submit</button>
            </form>

        </div>
    </div>
</div>
</body>
% include('footer.tpl')
