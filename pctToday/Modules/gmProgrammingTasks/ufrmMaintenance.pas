unit ufrmMaintenance;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, dxScrollbarAnnotations;

type
  TfrmMaintenance = class(TForm)
    pnlTop: TPanel;
    pnlProjects: TPanel;
    conITAssets: TADOConnection;
    datProjects: TADODataSet;
    datTasks: TADODataSet;
    datReleases: TADODataSet;
    datComments: TADODataSet;
    dsProjects: TDataSource;
    dsTasks: TDataSource;
    dsReleases: TDataSource;
    dsComments: TDataSource;
    tvProjects: TcxGridDBTableView;
    lvProjects: TcxGridLevel;
    grdProjects: TcxGrid;
    pnlTasks: TPanel;
    pnlReleases: TPanel;
    pnlComments: TPanel;
    grdTasks: TcxGrid;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdReleases: TcxGrid;
    tvReleases: TcxGridDBTableView;
    lvReleases: TcxGridLevel;
    grdComments: TcxGrid;
    tvComments: TcxGridDBTableView;
    lvComments: TcxGridLevel;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    Splitter3: TSplitter;
    cxStyleRepository1: TcxStyleRepository;
    GridTableViewStyleSheetDevExpress: TcxGridTableViewStyleSheet;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    cxStyle7: TcxStyle;
    cxStyle8: TcxStyle;
    cxStyle9: TcxStyle;
    cxStyle10: TcxStyle;
    cxStyle11: TcxStyle;
    cxStyle12: TcxStyle;
    cxStyle13: TcxStyle;
    cxStyle14: TcxStyle;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure OpenDataSets;
  public
    { Public declarations }
  end;

var
  frmMaintenance: TfrmMaintenance;

implementation

{$R *.dfm}

procedure TfrmMaintenance.FormShow(Sender: TObject);
begin
  OpenDataSets;
end;

procedure TfrmMaintenance.OpenDataSets;
var
  i : integer;
  J: Integer;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TADODataSet) then
    begin
      if TADODataSet(components[i]).Active = False then TADODataSet(components[i]).Active := True;
    end;
  end;

  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TcxGridDBTableView) then
    begin
      TcxGridDBTableView(components[i]).DataController.CreateAllItems;
      for J := 0 to TcxGridDBTableView(components[i]).ColumnCount - 1 do
      begin
        if TcxGridDBTableView(components[i]).Columns[J].Width > 150 then TcxGridDBTableView(components[i]).Columns[J].Width := 150;
      end;
    end;
  end;
end;

end.
