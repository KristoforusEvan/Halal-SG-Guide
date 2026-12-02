var usernameTersedia = false;
var emailTersedia = false;

function tampilStatusInput(idElemen, teks, tersedia) {
    var el = document.getElementById(idElemen);
    if (!el) {
        return;
    }
    el.textContent = teks;
    el.className = 'form-hint ' + (teks === '' ? '' : (tersedia ? 'status-tersedia' : 'status-terpakai'));
}

async function cekKetersediaanUsername() {
    var username = document.getElementById('username').value.trim();
    if (username === '' || !POLA_USERNAME.test(username)) {
        usernameTersedia = false;
        tampilStatusInput('statusUsername', '', true);
        return;
    }
    var hasil = await panggilApi('api/cek_akun.php?username=' + encodeURIComponent(username));
    if (hasil.sukses) {
        usernameTersedia = Boolean(hasil.tersedia);
        tampilStatusInput('statusUsername', hasil.pesan, usernameTersedia);
    } else {
        usernameTersedia = false;
    }
}

async function cekKetersediaanEmail() {
    var email = document.getElementById('email').value.trim().toLowerCase();
    if (email === '' || !POLA_EMAIL.test(email)) {
        emailTersedia = false;
        tampilStatusInput('statusEmail', '', true);
        return;
    }
    var hasil = await panggilApi('api/cek_akun.php?email=' + encodeURIComponent(email));
    if (hasil.sukses) {
        emailTersedia = Boolean(hasil.tersedia);
        tampilStatusInput('statusEmail', hasil.pesan, emailTersedia);
    } else {
        emailTersedia = false;
    }
}

document.addEventListener('DOMContentLoaded', async function () {
    await siapkanHalaman('tamu');

    var inputUsername = document.getElementById('username');
    var inputEmail = document.getElementById('email');

    inputUsername.addEventListener('blur', cekKetersediaanUsername);
    inputEmail.addEventListener('blur', cekKetersediaanEmail);

    inputUsername.addEventListener('input', function () {
        usernameTersedia = false;
        tampilStatusInput('statusUsername', '', true);
    });
    inputEmail.addEventListener('input', function () {
        emailTersedia = false;
        tampilStatusInput('statusEmail', '', true);
    });

    document.getElementById('formRegister').addEventListener('submit', async function (e) {
        e.preventDefault();

        var daftarError = fn_ValRegister();
        if (daftarError.length > 0) {
            tampilPesan(daftarError, 'error');
            return;
        }

        var tombolSubmit = this.querySelector('input[type="submit"]');
        if (tombolSubmit) {
            tombolSubmit.disabled = true;
        }

        await cekKetersediaanUsername();
        await cekKetersediaanEmail();

        if (!usernameTersedia || !emailTersedia) {
            if (tombolSubmit) {
                tombolSubmit.disabled = false;
            }
            tampilPesan('Silakan gunakan username dan email yang masih tersedia.', 'error');
            return;
        }

        var hasil = await panggilApi('api/register.php', {
            username: inputUsername.value.trim(),
            email: inputEmail.value.trim().toLowerCase(),
            password: document.getElementById('password').value
        });

        if (tombolSubmit) {
            tombolSubmit.disabled = false;
        }

        if (hasil.sukses) {
            tampilPesan(hasil.pesan, 'sukses');
            document.getElementById('formRegister').reset();
            usernameTersedia = false;
            emailTersedia = false;
            tampilStatusInput('statusUsername', '', true);
            tampilStatusInput('statusEmail', '', true);
            setTimeout(function () {
                window.location.href = 'login.xhtml';
            }, 1500);
        } else {
            tampilPesan(hasil.pesan, 'error');
        }
    });
});