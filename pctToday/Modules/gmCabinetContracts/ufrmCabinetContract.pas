unit ufrmCabinetContract;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxBarBuiltInMenu, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, Vcl.StdCtrls, cxPC,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, cxLabel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Menus, cxButtons;

type
  TfrmCabinetContract = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    btnAddRoom: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtBuyerName: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edtBuyerAddress: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    edtBuyerCity: TcxDBTextEdit;
    cxLabel9: TcxLabel;
    edtBuyerPhone: TcxDBTextEdit;
    edtBuyerState: TcxDBTextEdit;
    edtBuyerZip: TcxDBTextEdit;
    cxLabel10: TcxLabel;
    edtBuyerCell: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    edtJobAddress: TcxDBTextEdit;
    cxLabel13: TcxLabel;
    edtJobLocation: TcxDBTextEdit;
    cxDBTextEdit16: TcxDBTextEdit;
    edtJobZip: TcxDBTextEdit;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLabel11: TcxLabel;
    cxLabel14: TcxLabel;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    cxLabel17: TcxLabel;
    cxLabel18: TcxLabel;
    cxLabel19: TcxLabel;
    cxLabel20: TcxLabel;
    cxLabel21: TcxLabel;
    cxLabel22: TcxLabel;
    cxLabel23: TcxLabel;
    cxLabel24: TcxLabel;
    cxLabel25: TcxLabel;
    cxLabel26: TcxLabel;
    qryExterior: TFDQuery;
    qryInterior: TFDQuery;
    dsExterior: TDataSource;
    dsInterior: TDataSource;
    cbExterior: TcxDBLookupComboBox;
    cbInterior: TcxDBLookupComboBox;
    qryDoorBoxes: TFDQuery;
    dsDoorBoxes: TDataSource;
    cbDoorBoxes: TcxDBLookupComboBox;
    qryLowerDoors: TFDQuery;
    dsLowerDoors: TDataSource;
    qryUpperDoors: TFDQuery;
    dsUpperDoors: TDataSource;
    cbLowerDoors: TcxDBLookupComboBox;
    cbUpperDoors: TcxDBLookupComboBox;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    qryDrawerSlides: TFDQuery;
    dsDrawerSlides: TDataSource;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    cxButton1: TcxButton;
    datContract: TFDQuery;
    dsContract: TDataSource;
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCabinetContract: TfrmCabinetContract;

implementation

{$R *.dfm}

uses udmCabinetContract;

procedure TfrmCabinetContract.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();
end;

end.
