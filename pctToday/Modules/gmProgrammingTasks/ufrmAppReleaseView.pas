unit ufrmAppReleaseView;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  Vcl.ToolWin, Vcl.ComCtrls, Vcl.ExtCtrls, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Menus, JvMenus, JvComponentBase, JvSystemPopup,
  dxScrollbarAnnotations;

type
  TfrmAppReleaseView = class(TForm)
    qryReleases: TFDQuery;
    dsReleases: TDataSource;
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    pnlMain: TPanel;
    grdReleases: TcxGrid;
    tvReleases: TcxGridDBTableView;
    tvReleasesAppReleaseID: TcxGridDBColumn;
    tvReleasesTaskID: TcxGridDBColumn;
    tvReleasesexeName: TcxGridDBColumn;
    tvReleasesAppName: TcxGridDBColumn;
    tvReleasesReleaseDate: TcxGridDBColumn;
    tvReleasesReleaseVersion: TcxGridDBColumn;
    tvReleasesReleaseBy: TcxGridDBColumn;
    tvReleasesProjectID: TcxGridDBColumn;
    tvReleasesStatusID: TcxGridDBColumn;
    tvReleasesTask: TcxGridDBColumn;
    tvReleasesStartDateTime: TcxGridDBColumn;
    tvReleasesClosedDateTime: TcxGridDBColumn;
    tvReleasesTaskRequestDate: TcxGridDBColumn;
    tvReleasesTaskRequestBy: TcxGridDBColumn;
    tvReleasesRequestByName: TcxGridDBColumn;
    tvReleasesTaskAssignedDate: TcxGridDBColumn;
    tvReleasesTaskAssignedTo: TcxGridDBColumn;
    tvReleasesAssignedToName: TcxGridDBColumn;
    tvReleasesProject: TcxGridDBColumn;
    tvReleasesProjectRequestDate: TcxGridDBColumn;
    tvReleasesProjectRequestBy: TcxGridDBColumn;
    tvReleasesTaskStatus: TcxGridDBColumn;
    lvReleases: TcxGridLevel;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAppReleaseView: TfrmAppReleaseView;

implementation

{$R *.dfm}

procedure TfrmAppReleaseView.FormShow(Sender: TObject);
begin
  qryReleases.Close;
  qryReleases.Open();
end;

end.
