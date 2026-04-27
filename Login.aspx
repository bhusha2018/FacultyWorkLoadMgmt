<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Faculty_workload_mgmt.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - Faculty Workload System</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI'; }
body { height:100vh; overflow:hidden; }

body::before {
    content:"";
    position:absolute;
    width:100%; height:100%;
    background:url('Img/Bg.jpeg') no-repeat center center;
    background-size:cover;
    filter:blur(8px);
    transform:scale(1.1);
    z-index:-2;
}

body::after {
    content:"";
    position:absolute;
    width:100%; height:100%;
    background:rgba(0,0,0,0.35);
    z-index:-1;
}

.login-box {
    width:380px;
    padding:35px 30px;
    position:absolute;
    top:50%; left:50%;
    transform:translate(-50%,-50%);
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(18px);
    border-radius:20px;
    box-shadow:0 10px 40px rgba(0,0,0,0.4);
    text-align:center;
}

.user-icon { font-size:60px; color:white; margin-bottom:10px; }
.title { font-size:28px; margin-bottom:25px; color:white; }

.input-group { position:relative; margin-bottom:10px; }

.left-icon {
    position:absolute; left:15px; top:50%;
    transform:translateY(-50%);
    color:#555;
}

.eye-icon {
    position:absolute; right:15px; top:50%;
    transform:translateY(-50%);
    cursor:pointer;
    color:#555;
}

.input-field {
    width:100%;
    padding:12px 45px 12px 40px;
    border-radius:25px;
    border:none;
    outline:none;
    background:rgba(255,255,255,0.9);
}

.btn-login {
    width:100%;
    padding:12px;
    border-radius:25px;
    border:none;
    background:linear-gradient(to right,#0072ff,#00c6ff);
    color:white;
    font-weight:bold;
    cursor:pointer;
}

.options {
    display:flex;
    justify-content:space-between;
    font-size:13px;
    color:white;
    margin-top:5px;
}

.error { color:yellow; font-size:13px; }
</style>
</head>

<body>

<form id="form1" runat="server">

<div class="login-box">

<div class="user-icon">
<i class="fa-regular fa-user"></i>
</div>

<div class="title">Login</div>

<!-- USERNAME -->
<div class="input-group">
<i class="fa-solid fa-user left-icon"></i>

<asp:TextBox ID="txtUsername" runat="server" ClientIDMode="Static"
    CssClass="input-field"
    Placeholder="Username/Gmail"></asp:TextBox>
</div>

<asp:RequiredFieldValidator ID="rfvUser" runat="server"
    ControlToValidate="txtUsername"
    ErrorMessage="❌ Username required"
    CssClass="error" Display="Dynamic" />

<!-- PASSWORD -->
<div class="input-group">
<i class="fa-solid fa-lock left-icon"></i>

<asp:TextBox ID="txtPassword" runat="server" ClientIDMode="Static"
    TextMode="Password"
    CssClass="input-field"
    Placeholder="Password"></asp:TextBox>

<i class="fa-solid fa-eye eye-icon"
   onclick="togglePass('txtPassword', this)"></i>
</div>

<asp:RequiredFieldValidator ID="rfvPass" runat="server"
    ControlToValidate="txtPassword"
    ErrorMessage="❌ Password required"
    CssClass="error" Display="Dynamic" />

<div class="options">
    <label><input type="checkbox" /> Remember me</label>
    <a href="ForgotPassword.aspx" style="color:white;">Forgot?</a>
</div>

<asp:Button ID="btnLogin" runat="server"
    Text="LOG IN"
    CssClass="btn-login"
    OnClick="btnLogin_Click" />

<div style="margin-top:15px; color:white;">
    Don't have an account?
    <a href="Register.aspx" style="color:yellow;">Create Account</a>
</div>

</div>

</form>

<script>
    function togglePass(id, icon) {
        var txt = document.getElementById(id);
        if (txt.type === "password") {
            txt.type = "text";
            icon.classList.replace("fa-eye", "fa-eye-slash");
        } else {
            txt.type = "password";
            icon.classList.replace("fa-eye-slash", "fa-eye");
        }
    }

    window.onload = function () {
        if (sessionStorage.getItem('loginSuccess')) {
            sessionStorage.removeItem('loginSuccess');
        }

        setTimeout(function () {
            document.getElementById("txtUsername").value = "";
            document.getElementById("txtPassword").value = "";
        }, 100);
    };
</script>

</body>
</html>