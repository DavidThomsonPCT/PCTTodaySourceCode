unit ufrmPartsConstruction;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxCheckBox,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ADODB, DBClient, Provider,
  Grids, DBGrids, StdCtrls, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog;

type
  Tfrm = class(TPCTSecureForm)
    Panel1: TPanel;
    Panel2: TPanel;
    qryPartsConstruction: TADODataSet;
    dsPartsConstruction: TDataSource;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvDescription: TcxGridDBColumn;
    tvFramed: TcxGridDBColumn;
    tvEuro: TcxGridDBColumn;
    tvCloset: TcxGridDBColumn;
    dspPartsConstruction: TDataSetProvider;
    cdsPartsConstruction: TClientDataSet;
    Button1: TButton;
    datParts: TADODataSet;
    dspParts: TDataSetProvider;
    cdsParts: TClientDataSet;
    dsParts: TDataSource;
    DBGrid1: TDBGrid;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm: Tfrm;

implementation

uses uGasBinder, udmParts;

{$R *.dfm}

procedure Tfrm.Button1Click(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  cdsPartsConstruction.First;
  try
    while not cdsPartsConstruction.eof do
    begin
      for I := 1 to cdsPartsConstruction.FieldCount - 1 do
      begin
        cdsParts.Filter := 'Description = '+cdsPartsConstruction.FieldByName('Description').AsString;
        cdsParts.Filtered := True;
        

      end;
      cdsPartsConstruction.Next;
    end;

  finally
    cdsPartsConstruction.First;
  end;
end;

procedure Tfrm.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

end.
