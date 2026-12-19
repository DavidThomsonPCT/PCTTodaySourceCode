unit ufrmContractor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ComCtrls,
  ToolWin, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, cxTextEdit, cxCalendar, cxHyperLinkEdit,
  dxSkinscxPCPainter, cxGridCustomPopupMenu, cxGridPopupMenu, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, Vcl.AppEvnts;

type
  TfrmContractor = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton4: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton3: TToolButton;
    cxGrid1: TcxGrid;
    gvContractor: TcxGridDBTableView;
    Level1: TcxGridLevel;
    gvContractorJobID: TcxGridDBColumn;
    gvContractorJobNum: TcxGridDBColumn;
    gvContractorPart: TcxGridDBColumn;
    gvContractorSales_Class: TcxGridDBColumn;
    gvContractorContractor: TcxGridDBColumn;
    gvContractorJob_Name: TcxGridDBColumn;
    gvContractorJob_Location: TcxGridDBColumn;
    gvContractorCommitted_Delivery_Date: TcxGridDBColumn;
    gvContractorPlanned_Install_Date: TcxGridDBColumn;
    gvContractorStreet_Num: TcxGridDBColumn;
    gvContractorStreet_Name: TcxGridDBColumn;
    gvContractorProjectSuper: TcxGridDBColumn;
    gvContractorOfficePhone: TcxGridDBColumn;
    gvContractorCellPhone: TcxGridDBColumn;
    gvContractorEmail: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    gvContractorID: TcxGridDBColumn;
    gvContractorOwner: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvContractorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sContra : string;
  end;

var
  frmContractor: TfrmContractor;

implementation
uses ufrmDeliverySchedule;

{$R *.dfm}

procedure TfrmContractor.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmContractor.FormShow(Sender: TObject);
begin
  inherited;

  Toolbar1.SetFocus;
  Screen.Cursor := crHourglass;

  with frmDeliverySchedule.qryContractor do begin
      Close;
      sql.Clear;
      sql.add('SELECT *');
      sql.add('FROM DelInstView WHERE Contractor = '''+ sContra +''' ');
      Open;
    end;

    with gvContractor.DataController.Filter do begin
    BeginUpdate;
    try
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboOr;
      Root.AddItem(gvContractorCommitted_Delivery_Date, foToday, Null, '');
      Root.AddItem(gvContractorCommitted_Delivery_Date, foInFuture, Null, '');
    finally
      Active := True;
      EndUpdate;
    end;
    PCTExpandAll1.Click;
  end;

  screen.cursor := crArrow;
end;

procedure TfrmContractor.gvContractorEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (AItem = gvContractorEmail) then AAllow := True
  else AAllow := False;
end;

end.
