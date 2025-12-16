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

    <div class="row">
        <div class="col-md-12">
            <h4>Search Car Data</h4>

            <form method="get" action="/searchcar">
                <input type="text" name="q" placeholder="Cari mobil..." value="{{keyword}}"
                       class="form-control" style="max-width:300px; display:inline-block;">
                <button type="submit" class="btn btn-primary">Search</button>
            </form>

            <hr>

            % if keyword:
                <p>Mencari: <strong>{{keyword}}</strong></p>

                % if datas:
                    <h4>Hasil Pencarian:</h4>
                    <ul>
                    % for car in datas:
                        <li><strong>{{car['carname']}}</strong> - {{car['carbrand']}} - {{car['carmodel']}} - ${{car['carprice']}}</li>
                    % end
                    </ul>
                % else:
                    <p>Tidak ada hasil ditemukan.</p>
                % end

            % else:
                <p>Masukkan nama mobil untuk mencari data mobil.</p>
            % end
        </div>
    </div>

</div>
</body>
% include('footer.tpl')
