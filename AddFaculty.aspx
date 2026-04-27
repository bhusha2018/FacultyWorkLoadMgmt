<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddFaculty.aspx.cs" Inherits="Faculty_workload_mgmt.AddFaculty" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Add Faculty</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

<style>

/* BODY */
body {
    margin: 0;
    font-family: 'Segoe UI';
    height: 100vh;
    overflow: hidden;
}

/* BACKGROUND */
body::before {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: url('Img/faculty.jpg') no-repeat center center;
    background-size: cover;
    filter: blur(12px);
    transform: scale(1.1);
    z-index: -2;
}

/* OVERLAY */
body::after {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.35);
    z-index: -1;
}

/* CENTER FORM */
form {
    width: 100%;
    height: 100%;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* CARD */
.card {
    width: 100%;
    max-width: 380px;
    padding: 30px;
    background: rgba(255,255,255,0.18);
    backdrop-filter: blur(25px);
    border-radius: 25px;
    box-shadow: 0 20px 50px rgba(0,0,0,0.4);
    text-align: center;
    animation: slideUp 0.8s ease forwards;
}

@keyframes slideUp {
    0% { opacity: 0; transform: translateY(50px) scale(0.95); }
    100% { opacity: 1; transform: translateY(0) scale(1); }
}

.title {
    font-size: 24px;
    font-weight: 600;
    color: white;
    margin-bottom: 20px;
}

.input-group {
    position: relative;
    margin-bottom: 10px;
}

.input-group i {
    position: absolute;
    top: 50%;
    left: 14px;
    transform: translateY(-50%);
    color: #555;
}

.input {
    width: 100%;
    padding: 10px 12px 10px 38px;
    border-radius: 20px;
    border: none;
    outline: none;
    background: rgba(255,255,255,0.95);
    box-sizing: border-box;
}

.btn {
    width: 100%;
    padding: 12px;
    margin-top: 10px;
    border-radius: 25px;
    border: none;
    background: linear-gradient(to right, #4e73df, #1cc88a);
    color: white;
    font-weight: bold;
    cursor: pointer;
}

.btn:hover {
    transform: scale(1.07);
}

.msg {
    display: block;
    margin-top: 5px;
    font-weight: bold;
    color: yellow;
}

</style>
</head>

<body>

<form id="form1" runat="server">

<div class="card">

<div class="title">
    <i class="fa fa-user-plus"></i> Add Faculty
</div>

<!-- NAME -->
<div class="input-group">
    <i class="fa fa-user"></i>
    <asp:TextBox ID="txtName" runat="server" CssClass="input" Placeholder="Full Name"></asp:TextBox>
</div>
<asp:RequiredFieldValidator ID="rfvName" runat="server"
    ControlToValidate="txtName"
    ErrorMessage="❌ Name required"
    CssClass="msg" Display="Dynamic" />

<!-- EMAIL -->
<div class="input-group">
    <i class="fa fa-envelope"></i>
    <asp:TextBox ID="txtEmail" runat="server" CssClass="input" Placeholder="Email"></asp:TextBox>
</div>
<asp:RequiredFieldValidator ID="rfvEmail" runat="server"
    ControlToValidate="txtEmail"
    ErrorMessage="❌ Email required"
    CssClass="msg" Display="Dynamic" />

<asp:RegularExpressionValidator ID="revEmail" runat="server"
    ControlToValidate="txtEmail"
    ErrorMessage="❌ Only @gmail.com allowed"
    ValidationExpression="^[a-zA-Z0-9._%+-]+@gmail\.com$"
    CssClass="msg" Display="Dynamic" />

<!-- DEPARTMENT -->
<div class="input-group">
    <i class="fa fa-building"></i>
    <asp:DropDownList ID="ddlDept" runat="server" CssClass="input">
        <asp:ListItem Text="-- Select Department --" Value=""></asp:ListItem>
        <asp:ListItem>Computer</asp:ListItem>
        <asp:ListItem>IT</asp:ListItem>
        <asp:ListItem>Mechanical</asp:ListItem>
        <asp:ListItem>Electrical</asp:ListItem>
    </asp:DropDownList>
</div>
<asp:RequiredFieldValidator ID="rfvDept" runat="server"
    ControlToValidate="ddlDept"
    InitialValue=""
    ErrorMessage="❌ Select department"
    CssClass="msg" Display="Dynamic" />

<!-- CONTACT -->
<div class="input-group">
    <i class="fa fa-phone"></i>
    <asp:TextBox ID="txtContact" runat="server" CssClass="input" Placeholder="Contact"></asp:TextBox>
</div>
<asp:RequiredFieldValidator ID="rfvContact" runat="server"
    ControlToValidate="txtContact"
    ErrorMessage="❌ Contact required"
    CssClass="msg" Display="Dynamic" />

<asp:RegularExpressionValidator ID="revContact" runat="server"
    ControlToValidate="txtContact"
    ErrorMessage="❌ Enter 10 digit number"
    ValidationExpression="^[0-9]{10}$"
    CssClass="msg" Display="Dynamic" />

<!-- BUTTON -->
<asp:Button ID="btnAdd" runat="server"
    Text="Add Faculty"
    CssClass="btn"
    OnClick="btnAdd_Click"
    CausesValidation="true" />

<!-- MESSAGE -->
<asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>

</div>

</form>

</body>
</html>