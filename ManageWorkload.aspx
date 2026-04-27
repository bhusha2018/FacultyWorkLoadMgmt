<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageWorkload.aspx.cs" Inherits="Faculty_workload_mgmt.ManageWorkload" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Manage Workload</title>

<style>
body { margin: 0; font-family: 'Segoe UI'; height: 100vh; overflow: hidden; }

body::before {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: url('Img/Bg.jpeg') no-repeat center center;
    background-size: cover;
    filter: blur(10px);
    transform: scale(1.1);
    z-index: -2;
}

body::after {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.4);
    z-index: -1;
}

.box {
    width: 95%;
    margin: 20px auto;
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(18px);
    padding: 25px;
    border-radius: 15px;
}

h2 {
    text-align: center;
    font-size: 32px;
    font-weight: bold;
    background: linear-gradient(45deg, #00c6ff, #0072ff);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.search-box { text-align: center; margin-bottom: 15px; }

/* SEARCH INPUT */
#txtSearch {
    width: 320px;
    padding: 10px;
    border-radius: 8px;
    border: none;
}

/* BUTTONS */
#btnSearch, #btnReset, #btnPending {
    padding: 10px 18px;
    border-radius: 8px;
    border: none;
    margin-left: 5px;
    cursor: pointer;
}

#btnSearch { background: #28a745; color: white; }
#btnReset { background: #007bff; color: white; }
#btnPending { background: #dc3545; color: white; }

#btnSearch:hover, #btnReset:hover, #btnPending:hover {
    transform: scale(1.05);
}

/* BACK BUTTON */
#btnBack {
    padding: 10px 18px;
    border-radius: 8px;
    border: none;
    background: linear-gradient(45deg, #6c757d, #495057);
    color: white;
}

/* GRID */
.grid {
    width: 100%;
    margin-top: 20px;
    background: white;
    border-radius: 10px;
    overflow: hidden;
}

.grid th {
    background: linear-gradient(45deg, #0072ff, #00c6ff);
    color: white;
    padding: 12px;
    font-size: 15px;
}
.grid td {
    padding: 10px;
    text-align: center;
}

/* BUTTON STYLE */
/* COMMON BUTTON STYLE */
.grid input[type="submit"] {
    padding: 8px 16px;
    border-radius: 8px;
    border: none;
    margin: 2px;
    cursor: pointer;
    font-weight: bold;
    color: white;
    transition: 0.3s;
}

/* EDIT */
.grid input[value="Edit"] {
    background: linear-gradient(45deg, #f39c12, #e67e22);
}

/* DELETE */
.grid input[value="Delete"] {
    background: linear-gradient(45deg, #e74c3c, #c0392b);
}

/* UPDATE */
.grid input[value="Update"] {
    background: linear-gradient(45deg, #2ecc71, #27ae60);
}

/* CANCEL */
.grid input[value="Cancel"] {
    background: linear-gradient(45deg, #7f8c8d, #636e72);
}

/* HOVER EFFECT */
.grid input:hover {
    transform: scale(1.08);
}

/* EDIT BOX */
.grid input[type="text"] {
    background: #fff !important;
    color: #000 !important;
    border: 2px solid #007bff !important;
}

/* 🔴 PENDING */
.pending-row {
    background-color: #ffe5e5 !important;
    color: red;
    font-weight: bold;
}
</style>

</head>

<body>
<form runat="server">

<div class="box">

<h2>Manage Workload</h2>

<div style="text-align:right;">
    <asp:Button ID="btnBack" runat="server" Text="⬅ Back" OnClick="btnBack_Click" />
</div>

<div class="search-box">

    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search Faculty..." />

    <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" />

    <asp:Button ID="btnReset" runat="server" Text="All" OnClick="btnReset_Click" />

    <asp:Button ID="btnPending" runat="server" Text="Pending" OnClick="btnPending_Click" />

    <asp:Label ID="lblPending" runat="server" style="color:white; margin-left:10px;"></asp:Label>

</div>

<asp:GridView ID="gvWorkload" runat="server"
    CssClass="grid"
    AutoGenerateColumns="False"
    DataKeyNames="Id"
    OnRowEditing="gvWorkload_RowEditing"
    OnRowCancelingEdit="gvWorkload_RowCancelingEdit"
    OnRowUpdating="gvWorkload_RowUpdating"
    OnRowDeleting="gvWorkload_RowDeleting"
    OnRowDataBound="gvWorkload_RowDataBound">

    <Columns>
        <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="true" />
        <asp:BoundField DataField="Name" HeaderText="Faculty" ReadOnly="true" />
        <asp:BoundField DataField="Subject" HeaderText="Subject" />
        <asp:BoundField DataField="Hours" HeaderText="Hours" />

        <asp:CommandField ShowEditButton="true" ButtonType="Button" />
        <asp:CommandField ShowDeleteButton="true" ButtonType="Button" />
    </Columns>

</asp:GridView>

</div>

</form>
</body>
</html>