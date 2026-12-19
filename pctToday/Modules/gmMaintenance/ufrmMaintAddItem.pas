unit ufrmMaintAddItem;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxGraphics, dxSkinsCore,
  cxDBEdit,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.AppEvnts, Data.DB, Data.Win.ADODB,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmMaintAddItem = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label4: TLabel;
    edName: TcxTextEdit;
    datMaintenance: TADODataSet;
    qryDept: TADODataSet;
    dsDept: TDataSource;
    cbDept: TcxLookupComboBox;
    procedure btnPostClick(Sender: TObject);
    procedure cbDeptPropertiesEditValueChanged(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FMaintenanceID: integer;
    { Private declarations }
  public
    { Public declarations }
    property MaintenanceID: integer read FMaintenanceID write FMaintenanceID;
  end;

var
  frmMaintAddItem: TfrmMaintAddItem;

implementation

uses udmMaintenance;

{$R *.dfm}

procedure TfrmMaintAddItem.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  datMaintenance.Close;
  datMaintenance.Parameters.ParamByName('Dept').Value := cbDept.Text;
  datMaintenance.Parameters.ParamByName('Name').Value := edName.Text;
  datMaintenance.Open;
  if datMaintenance.RecordCount = 1 then
    FMaintenanceID := datMaintenance.FieldByName('NewID').AsInteger;
  datMaintenance.Close;
  Close;
end;

procedure TfrmMaintAddItem.cbDeptPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
end;

procedure TfrmMaintAddItem.FormShow(Sender: TObject);
begin
  qryDept.Close;
  qryDept.Open;
end;

end.
