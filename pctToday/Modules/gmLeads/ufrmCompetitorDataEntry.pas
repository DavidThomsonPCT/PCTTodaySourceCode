unit ufrmCompetitorDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, Menus, JvMenus, JvComponent, JvSystemPopup,
  ComCtrls, JvExControls, JvGradient, cxControls, cxContainer, cxEdit,
  cxGroupBox, ExtCtrls, ImgList, ToolWin, cxHyperLinkEdit, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLabel, cxTextEdit, udmLeads, cxMemo, cxCurrencyEdit,
  cxCheckBox, DB, cxSpinEdit, uFrameCompetitorDataEntry, cxPC, uFrameAnalytics, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, JvPageList, JvNavigationPane, JvXPCore, JvXPBar,
  uFrameLostJobs, JvComponentBase, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxDBData, PCTRefreshButton, PCTResetGrid, dxSkinsCore,
  StdCtrls, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, System.UITypes, dxBarBuiltInMenu, dxUIAClasses;

type
  TfrmCompetitorDataEntry = class(TForm)
    ToolBarTopButtons: TToolBar;
    Separator1: TToolButton;
    btnPost: TToolButton;
    Separator2: TToolButton;
    btnCancel: TToolButton;
    Separator3: TToolButton;
    pnlBackground: TPanel;
    cxPageControl1: TcxPageControl;
    tabInfo: TcxTabSheet;
    tabAnalytics: TcxTabSheet;
    frameCompetitorDataEntry1: TframeCompetitorDataEntry;
    pnlComments: TPanel;
    xpBarComments: TJvXPBar;
    grdComments: TcxGrid;
    grdCommentsDBTableViewComments: TcxGridDBTableView;
    grdCommentsDBTableViewCommentsID: TcxGridDBColumn;
    grdCommentsDBTableViewCommentsCompetitorID: TcxGridDBColumn;
    grdCommentsDBTableViewCommentsDate: TcxGridDBColumn;
    grdCommentsDBTableViewCommentsUserID: TcxGridDBColumn;
    grdCommentsDBTableViewCommentsCategory: TcxGridDBColumn;
    grdCommentsDBTableViewCommentsComments: TcxGridDBColumn;
    grdCommentsLevel1: TcxGridLevel;
    tabLostJobHistory: TcxTabSheet;
    frameLostJobs1: TframeLostJobs;
    btnCollapseAll: TToolButton;
    btnExpandAll: TToolButton;
    btnReset: TPCTResetGrid;
    btnRefresh: TPCTRefreshButton;
    Separator4: TToolButton;
    cbCompanyStatus: TcxDBComboBox;
    lblCompanyStatus: TcxLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdCommentsDBTableViewCommentsEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure xpBarCommentsCollapsedChange(Sender: TObject;
      Collapsing: Boolean);
    procedure cxPageControl1Change(Sender: TObject);
    procedure btnExpandAllClick(Sender: TObject);
    procedure btnCollapseAllClick(Sender: TObject);
    procedure grdCommentsDBTableViewCommentsCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure grdCommentsDBTableViewCommentsColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure grdCommentsDBTableViewCommentsCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure grdCommentsDBTableViewCommentsEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure grdCommentsDBTableViewCommentsKeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    bDatabaseHasBeenUpdated: Boolean;
    iCompetitorID: Integer;
  public
    { Public declarations }
    bPostBtnClicked: Boolean;
    procedure LoadForm(CompetitorID: Integer);
  end;

var
  frmCompetitorDataEntry: TfrmCompetitorDataEntry;

implementation

uses
  uGridOperations,  ufrmLeadsDataEntry, ufrmLeads;

{$R *.dfm}

procedure TfrmCompetitorDataEntry.FormCreate(Sender: TObject);
begin
  bDatabaseHasBeenUpdated:= False;
end;

procedure TfrmCompetitorDataEntry.btnPostClick(Sender: TObject);
begin
//  inherited;
  bPostBtnClicked:= True;
 { with dmLeads.qryCompetitors do begin
    if (state = dsInsert) or (State = dsEdit) then begin
      Post;
      bDatabaseHasBeenUpdated:= True;
    end;
  end;    // with}
  with dmLeads.qryCompetitors do begin
    if (state = dsInsert) or (State = dsEdit) then begin
      Post;
      bDatabaseHasBeenUpdated:= True;
    end;
  end;    // with
  with dmLeads.qryComments do begin
    if (state = dsInsert) or (State = dsEdit) then begin
      Post;
      bDatabaseHasBeenUpdated:= True;
    end;
  end;    // with
  bPostBtnClicked:= False;
  if bDatabaseHasBeenUpdated then
    MessageDlg('Information updated successfully', mtInformation, [mbOK],0);
end;

procedure TfrmCompetitorDataEntry.mitmAboutClick(Sender: TObject);
begin
//  inherited;
  frmLeads.mitmAboutClick(Sender);
end;

procedure TfrmCompetitorDataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
//  inherited;
  with dmLeads do begin
    if (qryCompetitors.State = dsEdit) or (qryCompetitors.State = dsInsert) or
       (qryComments.State = dsEdit) or (qryComments.State = dsInsert) then begin
      if MessageDlg('You have data that has not been saved to the database.' + #10#13 +
                    'Do you want to save this data now?', mtConfirmation, [mbYes, mbNo],
                    0) = mrYes then
        btnPost.Click;
      {else if MessageDlg('Are you sure?' + #10#13 + 'This data will be lost forever.' +
                      #10#13 + 'Click Yes to post your data or No to exit without saving.',
                      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        btnPost.Click; }
    end;
  end;    // with
  //dmLeads.qryCompetitors.Close;
  dmLeads.qryCompetitors.Close;
  dmLeads.qryComments.Close;
  dmLeads.qryLostJobs.Close;
  if bDatabaseHasBeenUpdated then
//    frmLeads.btnRefreshGrid.Click;
    frmLeads.btnRefreshGrid.Click;
end;

procedure TfrmCompetitorDataEntry.grdCommentsDBTableViewCommentsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmCompetitorDataEntry.grdCommentsDBTableViewCommentsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmCompetitorDataEntry.grdCommentsDBTableViewCommentsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCompetitorDataEntry.grdCommentsDBTableViewCommentsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;

  if (grdCommentsDBTableViewComments.Controller.FocusedRowIndex = -1) then
    AAllow := True;
end;

procedure TfrmCompetitorDataEntry.grdCommentsDBTableViewCommentsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmCompetitorDataEntry.grdCommentsDBTableViewCommentsKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if grdCommentsDBTableViewComments.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmCompetitorDataEntry.btnCancelClick(Sender: TObject);
begin
//  inherited;
  with cxPageControl1 do
  begin
    if Properties.ActivePage = tabInfo then
//    if Properties.Tabs[ActivePageIndex].Caption = 'Competitor Information' then
    begin
      {with dmLeads.qryCompetitors do begin
        if (State = dsEdit) or (State = dsInsert) then begin
          Close;
          Open;
        end;
      end;    // with  }
      with dmLeads.qryCompetitors do begin
        if (State = dsEdit) or (State = dsInsert) then begin
          Close;
          Open;
        end;
      end;    // with
      with dmLeads.qryComments do begin
        if (State = dsEdit) or (State = dsInsert) then begin
          Close;
          Open;
        end;
      end;    // with
    end;
  end;    // with
end;

procedure TfrmCompetitorDataEntry.FormShow(Sender: TObject);
begin
//  inherited;
  dmLeads.tblBusiness_Types.Close;
  dmLeads.tblBusiness_Types.Open;

  dmLeads.tblCities.Close;
  dmLeads.tblCities.Open;

  dmLeads.tblStates.Close;
  dmLeads.tblStates.Open;

  dmLeads.tblTerritories.Close;
  dmLeads.tblTerritories.Open;

  dmLeads.tblCabinet_Sources.Close;
  dmLeads.tblCabinet_Sources.Open;

  dmLeads.tblTrucks.Close;
  dmLeads.tblTrucks.Open;

  dmLeads.tblComparisons.Close;
  dmLeads.tblComparisons.Open;

  dmLeads.tblComment_Options.Close;
  dmLeads.tblComment_Options.Open;
  //cxPageControl1.ActivePageIndex:= 0;
  cxPageControl1.OnChange(cxPageControl1);
end;

procedure TfrmCompetitorDataEntry.xpBarCommentsCollapsedChange(
  Sender: TObject; Collapsing: Boolean);
begin
//  inherited;
  if Collapsing then begin
    while pnlComments.Height > xpBarComments.Height do
    begin
      pnlComments.Height := pnlComments.Height - 10;
      Application.ProcessMessages;
    end;    // while
  end
  else
  begin
    while pnlComments.Height < (self.Height) div 3 do
    begin
      pnlComments.Height:= pnlComments.Height + 10;
      Application.ProcessMessages;
    end;    // while
  end;
end;

procedure TfrmCompetitorDataEntry.cxPageControl1Change(Sender: TObject);
begin
//  inherited;
  if cxPageControl1.ActivePage = tabLostJobHistory then
  begin
    if not dmLeads.qryLostJobs.Active then
    begin
      if dmLeads.qryCompetitors.State <> dsInsert
      then
      begin
        with dmLeads.qryLostJobs do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT * FROM Bidlog WHERE awardedto = ''' + frameCompetitorDataEntry1.edCompanyName.Text + '''');
          Open;
        end;    // with
      end;
    end;
    btnExpandAll.Visible:= True;
    btnCollapseAll.Visible:= True;
    btnReset.Visible:= True;
    btnRefresh.Visible:= True;
    Separator3.Visible:= True;
    Separator4.Visible:= True;
  end
  else
  begin
    btnExpandAll.Visible:= False;
    btnCollapseAll.Visible:= False;
    btnReset.Visible:= False;
    btnRefresh.Visible:= False;
    Separator3.Visible:= False;
    Separator4.Visible:= False;
  end;
end;

procedure TfrmCompetitorDataEntry.btnExpandAllClick(Sender: TObject);
begin
//  inherited;
  frameLostJobs1.grdLostJobsDBTableViewLostJobHistory.ViewData.Expand(True);
end;

procedure TfrmCompetitorDataEntry.btnCollapseAllClick(Sender: TObject);
begin
//  inherited;
  frameLostJobs1.grdLostJobsDBTableViewLostJobHistory.ViewData.Collapse(true);
end;

procedure TfrmCompetitorDataEntry.LoadForm(CompetitorID: Integer);
begin
  iCompetitorID:= CompetitorID;

  with dmLeads.qryCompAnalytics do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Analytics WHERE CompetitorID = ' + IntToStr(CompetitorID));
    Open;
  end;    // with

  with dmLeads.qryCompetitors do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Competitors WHERE ID = ' + IntToStr(CompetitorID));
    Open;
  end;    // with

  with dmLeads.qryComments do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Comments WHERE CompetitorID = ' + IntToStr(CompetitorID));
    Open;
  end;    // with
end;

end.

