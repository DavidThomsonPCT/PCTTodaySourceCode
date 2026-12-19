unit ufrmEditOccupier;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, ADODB, DBClient,
  Provider, Mask, DBCtrls, cxGraphics, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters, cxImage, cxDBEdit,
  dxUIAClasses;

type
  TfrmEditOccupier = class(TForm)
    pnlBody: TPanel;
    pnlButton: TPanel;
    datHotSpot: TADODataSet;
    datOccupier: TADODataSet;
    dspOccupier: TDataSetProvider;
    dsOccupier: TDataSource;
    cdsOccupier: TClientDataSet;
    txtFirstName: TDBEdit;
    DBEdit2: TDBEdit;
    txtLastName: TDBEdit;
    txtExtension: TDBEdit;
    ADOCommand: TADOCommand;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    txtLoginID: TDBEdit;
    txtEmail: TDBEdit;
    Label4: TLabel;
    txtPhone: TDBEdit;
    Label5: TLabel;
    DBCheckBox1: TDBCheckBox;
    Label6: TLabel;
    OpenDialog: TOpenDialog;
    Label7: TLabel;
    Label8: TLabel;
    txtKeyCard: TDBEdit;
    Label9: TLabel;
    datDepartment: TADODataSet;
    Label10: TLabel;
    txtTitle: TDBEdit;
    Label11: TLabel;
    HotSpotType: TADODataSet;
    dsHotSpot: TDataSource;
    cbType: TcxDBLookupComboBox;
    cbDepartment: TcxDBLookupComboBox;
    dsDepartment: TDataSource;
    btnCancel: TButton;
    btnOk: TButton;
    btnNew: TButton;
    btnDelete: TButton;
    btnAssign: TButton;
    btnLoadImage: TButton;
    imgPerson: TcxDBImage;
    qryHotSpotID: TADODataSet;
    procedure btnCancelClick(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure dsOccupierStateChange(Sender: TObject);
    procedure btnLoadImageClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsOccupierNewRecord(DataSet: TDataSet);
    procedure btnDeleteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    FHotSpotID: Integer;
    FOccupierID: Integer;
    FTypeID: Integer;
    HasChanged: Boolean;
    procedure ReadOccupierRecord(aOccupierID: Integer);
    procedure SaveOccupier;
    procedure SetEditMode(aInEdit: Boolean);
    function GetUserAtHotSpot(aHotSpotID: Integer): Integer;
  public
    { Public declarations }
    constructor Create(aHotSpotID: Integer); overload;
    constructor Create(aOccupierID, aTypeID: Integer); overload;
  end;

var
  frmEditOccupier: TfrmEditOccupier;

implementation

uses
  udmSeatingChart, ufrmEmployeeSearch;

{$R *.dfm}

procedure TfrmEditOccupier.btnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmEditOccupier.btnDeleteClick(Sender: TObject);
begin
  if (MessageDlg('Delete this record?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cdsOccupier.Delete;
    SaveOccupier;
  end;
end;

procedure TfrmEditOccupier.btnLoadImageClick(Sender: TObject);
var
  fs: TFileStream;
  bs: TStream;
begin
  if (OpenDialog.Execute) then
  begin
    fs := TFileStream.Create(OpenDialog.Filename, fmOpenRead);
    try
      if not (cdsOccupier.State in [dsEdit, dsInsert]) then cdsOccupier.Edit;
      cdsOccupier.FieldByName('Image').Clear;
      bs := cdsOccupier.CreateBlobStream(cdsOccupier.FieldByName('Image'), bmWrite);
      try
        bs.CopyFrom(fs, fs.Size);
      finally
        bs.Free;
      end;
    finally
      fs.Free;
    end;
  end;
end;

procedure TfrmEditOccupier.btnNewClick(Sender: TObject);
begin
  cdsOccupier.Append;
  cbType.ItemIndex := 0;
  cbType.SetFocus;
end;

procedure TfrmEditOccupier.btnOkClick(Sender: TObject);
begin
  SaveOccupier;
  Close;
end;

procedure TfrmEditOccupier.cdsOccupierNewRecord(DataSet: TDataSet);
begin
  cdsOccupier.FieldByName('FKTypeID').AsInteger := 1;
  cdsOccupier.FieldByName('IsAdmin').AsBoolean := false;
end;

constructor TfrmEditOccupier.Create(aOccupierID, aTypeID: Integer);
begin
  inherited Create(Application);

  datDepartment.Open;
  HasChanged := false;
  FHotSpotID := -1;
  FOccupierID := aOccupierID;
  FTypeID := aTypeID;
end;

constructor TfrmEditOccupier.Create(aHotSpotID: Integer);
begin
  inherited Create(Application);
  datDepartment.Open;
  HasChanged := false;
  FHotSpotID := aHotSpotID;
  FOccupierID := -1;
end;

procedure TfrmEditOccupier.dsOccupierStateChange(Sender: TObject);
begin
  case cdsOccupier.State of
    dsBrowse: SetEditMode(false);
    dsEdit, dsInsert: SetEditMode(true);
  end;
end;

procedure TfrmEditOccupier.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (HasChanged) then ModalResult := mrOk;
end;

procedure TfrmEditOccupier.FormShow(Sender: TObject);
begin
  HotSpotType.Close;
  HotSpotType.Open;
  if (FHotSpotID <> -1) then
    FOccupierID := GetUserAtHotSpot(FHotSpotID);
  ReadOccupierRecord(FOccupierID);
  if (cdsOccupier.RecordCount = 0) then btnNewClick(nil);
end;

function TfrmEditOccupier.GetUserAtHotSpot(aHotSpotID: Integer): Integer;
begin
  Result := -1;
  qryHotSpotID.Close;
  qryHotSpotID.Parameters.ParamByName('HotSpotID').Value := aHotspotID;
  qryHotSpotID.Open;
  if (qryHotSpotID.RecordCount = 1) then
  begin
    if (not qryHotSpotID.Fields[0].IsNull) then Result := qryHotSpotID.Fields[0].AsInteger;
  end;
end;

procedure TfrmEditOccupier.ReadOccupierRecord(aOccupierID: Integer);
begin
  with cdsOccupier do
  begin
    Close;
    datOccupier.CommandText := 'SELECT * FROM Occupier ' +
      'WHERE OccupierID = ' + IntToStr(aOccupierID);
    Open;
  end;
end;

procedure TfrmEditOccupier.SaveOccupier;
begin
  if (cdsOccupier.State in [dsEdit, dsInsert]) then cdsOccupier.Post;
  if (cdsOccupier.ChangeCount > 0) then
  begin
    cdsOccupier.ApplyUpdates(0);
    HasChanged := true;
  end;
end;

procedure TfrmEditOccupier.SetEditMode(aInEdit: Boolean);
begin
  btnNew.Enabled := (not aInEdit);
  btnDelete.Enabled := (not aInEdit) and (cdsOccupier.RecordCount > 0);
  btnAssign.Enabled := (not aInEdit) and (cdsOccupier.RecordCount > 0);
  btnOk.Enabled := aInEdit;
end;

end.
