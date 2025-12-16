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
            <h4>View Car Data</h4>

            <table class="table">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Brand</th>
                    <th>Model</th>
                    <th>Price (USD)</th>
                </tr>
                </thead>

                <tbody>
                % for data in rows:
                    <tr>
                        <td>{{data['id']}}</td>
                        <td>{{data['carname']}}</td>
                        <td>{{data['carbrand']}}</td>
                        <td>{{data['carmodel']}}</td>
                        <td>{{data['carprice']}}</td>
                    </tr>
                % end
                </tbody>
            </table>

        </div>
    </div>
</div>
</body>
% include('footer.tpl')
