<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewFaculty.aspx.cs" Inherits="Faculty_workload_mgmt.ViewFaculty" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Faculty Workload</title>

<style>

body { margin:0; font-family:'Segoe UI'; overflow:hidden; }

/* BACKGROUND */
body::before {
    content:"";
    position:fixed;
    width:100%;
    height:100%;
    background:url('Img/faculty.jpg') no-repeat center center;
    background-size:cover;
    filter:blur(8px);
    transform:scale(1.1);
    z-index:-2;
}

body::after {
    content:"";
    position:fixed;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.4);
    z-index:-1;
}

.container { padding:30px; }

/* 🔥 TITLE CENTER + COLOR */
h2 {
    text-align:center;
    color:#00e6e6;
    font-size:32px;
    margin-bottom:20px;
}

/* 🔍 SEARCH CENTER */
.search-box {
    text-align:center;
    margin-bottom:15px;
}

/* SEARCH INPUT */
.search-box input[type="text"] {
    padding:12px;
    width:300px;
    border-radius:8px;
    border:none;
}

/* BUTTON COMMON */
.search-box input[type="submit"] {
    padding:10px 18px;
    border:none;
    border-radius:8px;
    color:white;
    margin-left:5px;
    cursor:pointer;
}

/* COLORS */
#btnSearch { background:#28a745; }
#btnAll { background:#17a2b8; }

/* ACTIVE BUTTON */
.active-btn {
    background:#ff9800 !important;
    transform:scale(1.05);
}

/* TOTAL LABEL */
.total-count {
    color:white;
    text-align:center;
    margin-bottom:10px;
    font-size:18px;
}

/* TABLE */
.table-box {
    width:90%;
    margin:auto;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(15px);
    padding:20px;
    border-radius:15px;
}

/* GRID CENTER */
.grid {
    margin:auto;
}

/* HEADER */
.grid th {
    background:#0072ff;
    color:white;
    padding:10px;
}

/* CELLS */
.grid td {
    padding:10px;
    text-align:center;
    background:rgba(255,255,255,0.9);
}

/* BUTTONS */
.grid input[type="submit"] {
    padding:6px 12px;
    border-radius:6px;
    border:none;
    color:white;
}

.grid input[value="Edit"] { background:orange; }
.grid input[value="Delete"] { background:red; }
.grid input[value="Update"] { background:green; }
.grid input[value="Cancel"] { background:gray; }

/* ROW COLORS */
.pending { background:#ffe5e5 !important; color:red; }
.heavy { background:#e6ffe6 !important; color:green; }

.btn {
    padding:8px 15px;
    background:#333;
    color:white;
    border-radius:6px;
}

</style>
</head>

<body>
<form runat="server">

<div class="container">

<asp:Button ID="btnBack" runat="server" Text="⬅ Back"
    CssClass="btn" OnClick="btnBack_Click" />

<h2>Faculty Workload</h2>

<!-- 🔍 SEARCH -->
<div class="search-box">
    <asp:TextBox ID="txtSearch" runat="server"
        placeholder="Search Faculty..."
        AutoPostBack="true"
        OnTextChanged="txtSearch_TextChanged" />

    <asp:Button ID="btnSearch" runat="server"
        Text="Search"
        OnClick="btnSearch_Click" />

    <asp:Button ID="btnAll" runat="server"
        Text="All"
        OnClick="btnAll_Click" />
</div>

<!-- 🔢 TOTAL -->
<div class="total-count">
    <asp:Label ID="lblTotal" runat="server" Text=""></asp:Label>
</div>

<div class="table-box">

<asp:GridView ID="gvFaculty" runat="server"
    CssClass="grid"
    AutoGenerateColumns="False"
    DataKeyNames="AssignId"
    OnRowEditing="gvFaculty_RowEditing"
    OnRowCancelingEdit="gvFaculty_RowCancelingEdit"
    OnRowUpdating="gvFaculty_RowUpdating"
    OnRowDeleting="gvFaculty_RowDeleting"
    OnRowDataBound="gvFaculty_RowDataBound">

    <Columns>

        <asp:BoundField DataField="Id" HeaderText="Faculty ID" ReadOnly="true" />
        <asp:BoundField DataField="Name" HeaderText="Name" ReadOnly="true" />
        <asp:BoundField DataField="Email" HeaderText="Email" ReadOnly="true" />
        <asp:BoundField DataField="Department" HeaderText="Department" ReadOnly="true" />
        <asp:BoundField DataField="Contact" HeaderText="Contact" ReadOnly="true" />

        <asp:TemplateField HeaderText="Subject">
            <ItemTemplate>
                <%# Eval("Subject") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtSubject" runat="server"
                    Text='<%# Bind("Subject") %>' />
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Hours">
            <ItemTemplate>
                <%# Eval("Hours") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtHours" runat="server"
                    Text='<%# Bind("Hours") %>' />
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:CommandField ShowEditButton="true" ButtonType="Button" />
        <asp:CommandField ShowDeleteButton="true" ButtonType="Button" />

    </Columns>

</asp:GridView>

</div>
</div>

</form>
</body>
</html>