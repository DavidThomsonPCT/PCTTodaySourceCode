unit ufrmPendingNewEmployees;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  Vcl.StdCtrls, cxLabel, cxTextEdit, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDBEdit,
  cxButtonEdit, System.UITypes;

type
  TfrmPendingNewEmployees = class(TForm)
    qrySearch: TFDQuery;
    dsSearch: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    edtFirstName: TcxTextEdit;
    edtMiddleName: TcxTextEdit;
    edtLastName: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    btnClear: TButton;
    edtBadgeNumber: TcxTextEdit;
    grdSearch: TcxGrid;
    tvSearch: TcxGridDBTableView;
    tvSearchEmployeeID: TcxGridDBColumn;
    tvSearchBadgeNumber: TcxGridDBColumn;
    tvSearchFirstName: TcxGridDBColumn;
    tvSearchMiddleName: TcxGridDBColumn;
    tvSearchLastName: TcxGridDBColumn;
    tvSearchEmployeeStatus: TcxGridDBColumn;
    tvSearchJobTitle: TcxGridDBColumn;
    tvSearchMainDepartment: TcxGridDBColumn;
    tvSearchDepartment: TcxGridDBColumn;
    tvSearchManager: TcxGridDBColumn;
    tvSearchHireDate: TcxGridDBColumn;
    lvSearch: TcxGridLevel;
    cmdLink: TFDCommand;
    tvSearchLink: TcxGridDBColumn;
    btnCreateEmployee: TButton;
    cmdNewEmployee: TFDCommand;
    qryGetEmployeeID: TFDQuery;
    procedure btnClearClick(Sender: TObject);
    procedure edtFirstNamePropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSearchLinkPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnCreateEmployeeClick(Sender: TObject);
  private
    FFirstName: String;
    FLastName: String;
    FUserID: String;
    FPendingID: integer;
    { Private declarations }
    procedure GetMatches(const aFirstName, aMiddleName, aLastName,
      aBadge: String);
  public
    { Public declarations }
    property PendingID: integer read FPendingID write FPendingID;
    property FirstName: String read FFirstName write FFirstName;
    property LastName: String read FLastName write FLastName;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPendingNewEmployees: TfrmPendingNewEmployees;

implementation

{$R *.dfm}

uses udmEmployees, ufrmEmployee;

procedure TfrmPendingNewEmployees.btnClearClick(Sender: TObject);
begin
  edtFirstName.Clear;
  edtMiddleName.Clear;
  edtLastName.Clear;
  edtBadgeNumber.Clear;
end;

procedure TfrmPendingNewEmployees.btnCreateEmployeeClick(Sender: TObject);
var
  frmEmployee : TfrmEmployee;
  iEmployeeID: integer;
begin
  if (MessageDlg('Create Employee?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdNewEmployee.ParamByName('PendingID').AsInteger := FPendingID;
    cmdNewEmployee.Execute();

    qryGetEmployeeID.Close;
    qryGetEmployeeID.ParamByName('PendingID').AsInteger := FPendingID;
    qryGetEmployeeID.Open();
    if qryGetEmployeeID.RecordCount = 1 then
    begin
      iEmployeeID := qryGetEmployeeID.FieldByName('EmployeeID').AsInteger;
      frmEmployee := TfrmEmployee.Create(Self);
      try
        frmEmployee.EmployeeID := iEmployeeID;
        frmEmployee.UserID := FUserID;
        frmEmployee.ShowModal;
      finally
        frmEmployee.Release;
      end;
    end;
  end;
  Close;
end;

procedure TfrmPendingNewEmployees.edtFirstNamePropertiesChange(Sender: TObject);
begin
  if Length((Sender AS TcxTextEdit).Text) = 0 then
    (Sender AS TcxTextEdit).Style.Color := $00B3B3FF
  else
  begin
    (Sender AS TcxTextEdit).Style.Color := clWindow;
    GetMatches(edtFirstName.Text, edtMiddleName.Text, edtLastName.Text, edtBadgeNumber.Text);
  end;
end;

procedure TfrmPendingNewEmployees.FormShow(Sender: TObject);
begin
  edtFirstName.Text := FFirstName;
  edtLastName.Text := FLastName;
  if (Length(edtFirstName.Text) > 0) or (Length(edtLastName.Text) > 0) then
  begin
    GetMatches(edtFirstName.Text, edtMiddleName.Text, edtLastName.Text, edtBadgeNumber.Text);
  end;
end;

procedure TfrmPendingNewEmployees.GetMatches(const aFirstName, aMiddleName,
  aLastName, aBadge: String);
begin
  qrySearch.Close;
  qrySearch.ParamByName('FirstName').Value := aFirstName;
  qrySearch.ParamByName('MiddleName').Value := aMiddleName;
  qrySearch.ParamByName('LastName').Value := aLastName;
  qrySearch.ParamByName('Badge').Value := aBadge;
  qrySearch.Open;
end;

procedure TfrmPendingNewEmployees.tvSearchLinkPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID : integer;
  sEmployeeID : String;
  frmEmployee : TfrmEmployee;
begin
  inherited;
  if (MessageDlg('Link Employee to Pending Employee?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if tvSearch.Controller.SelectedRecordCount < 1 then exit;

    cmdLink.ParamByName('EmployeeID').AsInteger := StrToIntDef(sEmployeeID, -1);
    cmdLink.ParamByName('PendingID').AsInteger := FPendingID;
    cmdLink.ParamByName('UserID').AsString := FUserID;
    cmdLink.Execute();

    iRecordID := tvSearch.Controller.SelectedRecords[0].RecordIndex;
    sEmployeeID := tvSearch.DataController.GetValue(iRecordID, tvSearchEmployeeID.Index);
    frmEmployee := TfrmEmployee.Create(Self);
    try
      frmEmployee.EmployeeID := StrToIntDef(sEmployeeID, -1);
      frmEmployee.UserID := FUserID;
      frmEmployee.ShowModal;
    finally
      frmEmployee.Release;
    end;
  end;
  Close;
end;

end.
