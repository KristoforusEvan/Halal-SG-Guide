document.addEventListener('DOMContentLoaded', async function () {
    await siapkanHalaman('tamu');

    document.getElementById('formLogin').addEventListener('submit', async function (e) {
        e.preventDefault();

        var daftarError = fn_ValLogin();
        if (daftarError.length > 0) {
            tampilPesan(daftarError, 'error');
            return;
        }

        var tombolSubmit = this.querySelector('input[type="submit"]');
        if (tombolSubmit) {
            tombolSubmit.disabled = true;
        }

        var hasil = await panggilApi('api/login.php', {
            email: document.getElementById('email').value.trim(),
            password: document.getElementById('password').value
        });

        if (tombolSubmit) {
            tombolSubmit.disabled = false;
        }

        if (hasil.sukses) {
            if (hasil.role === 'admin') {
                window.location.href = 'admin.xhtml';
                return;
            }
            
            var params = new URLSearchParams(window.location.search);
            var redirect = params.get('redirect');
            if (redirect && /^detail\.xhtml\?id=[0-9]+$/.test(redirect)) {
                window.location.href = redirect;
            } else {
                window.location.href = 'index.xhtml';
            }
        } else {
            tampilPesan(hasil.pesan, 'error');
        }
    });
});