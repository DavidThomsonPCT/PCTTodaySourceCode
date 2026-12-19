unit ufrmChangelogEmployeeJobTitle;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxContainer, cxCurrencyEdit,
  cxCalendar, cxTextEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxDBEdit, Vcl.StdCtrls, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxDBLookupComboBox, Data.Win.ADODB;

type
  TfrmChangelogEmployeeJobTitle = class(TForm)
    dsChangelog: TDataSource;
    dsEmployee: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvChangelog: TcxGridDBTableView;
    lvChangelog: TcxGridLevel;
    grdChangelog: TcxGrid;
    Label1: TLabel;
    edtFullName: TcxDBTextEdit;
    Label2: TLabel;
    edtJobTitle: TcxDBTextEdit;
    Label3: TLabel;
    edtMainDepartment: TcxDBTextEdit;
    Label4: TLabel;
    edtDepartment: TcxDBTextEdit;
    Label5: TLabel;
    edtManager: TcxDBTextEdit;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogEmployeeID: TcxGridDBColumn;
    tvChangelogJobTitle: TcxGridDBColumn;
    tvChangelogStartDate: TcxGridDBColumn;
    tvChangelogComments: TcxGridDBColumn;
    tvChangelogLoggedBy: TcxGridDBColumn;
    tvChangelogLoggedDate: TcxGridDBColumn;
    qryChangelog: TADODataSet;
    qryEmployee: TADODataSet;
    procedure tvChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
  private
    FBadgeNumber: integer;
    { Private declarations }
  public
    { Public declarations }
    property BadgeNumber: integer read FBadgeNumber write FBadgeNumber;
  end;

var
  frmChangelogEmployeeJobTitle: TfrmChangelogEmployeeJobTitle;

implementation

{$R *.dfm}

uses udmTrainingMain;

procedure TfrmChangelogEmployeeJobTitle.FormShow(Sender: TObject);
begin
  qryEmployee.Close;
  qryEmployee.Parameters.ParamByName('BadgeNumber').Value := FBadgeNumber;
  qryEmployee.Open;

  qryChangelog.Close;
  qryChangelog.Parameters.ParamByName('BadgeNumber').Value := FBadgeNumber;
  qryChangelog.Open;
end;

procedure TfrmChangelogEmployeeJobTitle.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
