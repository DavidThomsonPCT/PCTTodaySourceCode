unit ufrmShowroomSections;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, dxUIAClasses;

type
  TfrmShowroomSections = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLookups: TJvCaptionPanel;
    tvLookups: TcxGridDBTableView;
    lvLookups: TcxGridLevel;
    grdLookups: TcxGrid;
    datSections: TFDQuery;
    dsSections: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    qrySectionTypes: TFDQuery;
    dsSectionTypes: TDataSource;
    tvLookupsSectionTypeID: TcxGridDBColumn;
    qryDesignations: TFDQuery;
    dsDesignations: TDataSource;
    tvLookupsDesignationID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FTableName: String;
    { Private declarations }
  public
    { Public declarations }
    property TableName: String read FTableName write FTableName;
  end;

var
  frmShowroomSections: TfrmShowroomSections;

implementation

{$R *.dfm}

uses udmShowroomLocations;

procedure TfrmShowroomSections.acCancelExecute(Sender: TObject);
begin
  datSections.Cancel;
end;

procedure TfrmShowroomSections.acSaveExecute(Sender: TObject);
begin
  if datSections.State in [dsEdit, dsInsert] then datSections.Post;
end;

procedure TfrmShowroomSections.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datSections.Active) and (datSections.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmShowroomSections.FormShow(Sender: TObject);
begin
  qrySectionTypes.Close;
  qrySectionTypes.Open();

  qryDesignations.Close;
  qryDesignations.Open();

  datSections.Close;
  datSections.Open();
end;

end.
