unit ufrmForcast;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  DB, ADODB, cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid,
  ExtCtrls, ToolWin, ComCtrls, DateUtils, cxLabel, cxContainer, cxEdit,
  cxTextEdit, cxCurrencyEdit, StrUtils, cxDBEdit, Menus, JvMenus, ImgList,
  uPCTSecureForm, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxDBData, cxDBLookupComboBox, cxCalendar, dxSkinsCore,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, System.UITypes;

type
  TfrmForcast = class(TPCTSecureForm)
    pnlTotals: TPanel;
    grdForcastDBTableView1: TcxGridDBTableView;
    grdForcastLevel1: TcxGridLevel;
    grdForcast: TcxGrid;
    grdForcastDBTableView1Start_Date: TcxGridDBColumn;
    grdForcastDBTableView1Site_Ready_Date: TcxGridDBColumn;
    grdForcastDBTableView1Quarter: TcxGridDBColumn;
    grdForcastDBTableView1Amount: TcxGridDBColumn;
    grdForcastDBTableView1Comments: TcxGridDBColumn;
    lblYearlyTotal: TcxLabel;
    edYear: TcxDBCurrencyEdit;
    JvPopupMenu1: TJvPopupMenu;
    ExpandAll1: TMenuItem;
    CollapseAll1: TMenuItem;
    Exit1: TMenuItem;
    DeleteRecord1: TMenuItem;
    ToolBar1: TToolBar;
    btnPost: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    grdForcastDBTableView1Contractor: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure ExpandAll1Click(Sender: TObject);
    procedure CollapseAll1Click(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnContractorHistoryClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure grdForcastDBTableView1CustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure grdForcastDBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);

  private
    { Private declarations }
    bForceQuit: Boolean;
    sYear: String;
    //AppLog: TLogFile;
  public
    { Public declarations }
    sContractor: String;
    procedure ForceQuit;
    procedure UpdateTotals;
    function GetQuarter(SiteReady: TDateTime): String;
  end;

var
  frmForcast: TfrmForcast;

implementation

uses
  ufrmContractorHistory, uHandleQuotes, udmLeads, ufrmLeads;

{$R *.dfm}

procedure TfrmForcast.FormCreate(Sender: TObject);
begin
  FormRev:= '1.2h';
  inherited;
end;

procedure TfrmForcast.FormShow(Sender: TObject);
var 
	iYear: Integer;
begin
  inherited;

  // lets get the current year
  iYear := YearOf(Now);
  if MonthOf(Now) = 10 then
    Inc(iYear);
  sYear := IntToStr(iYear);  
  sYear := RightStr(sYear,2);         //07 instead of 2007

  self.Caption := 'Forecast  -  ' + sContractor;

  with dmLeads.qryForcast do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_ForcastLog WHERE Contractor = '''+sContractor+''' ');
    Open;
  end;
//  UpdateTotals;
  CollapseAll1Click(self);
end;

procedure TfrmForcast.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  
  if (dmLeads.qryForcast.State = dsInsert) or (dmLeads.qryForcast.state = dsEdit) then 
  begin
    if (MessageDlg('Your changes have not been saved.'+#13+#10+'      Would you like to save now?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      dmLeads.qryForcast.Post;
  end; 
  
  UpdateTotals;
  dmLeads.qryForcast.Close;
  if frmContractorHistory <> nil then 
  begin
    with frmContractorHistory do 
	begin
      if Visible then
        if WindowState = wsNormal then 
		begin //opened by this form.
          Close;
          FreeAndNil(frmContractorHistory);
        end;
    end;    // with
  end;
end;

function TfrmForcast.GetQuarter(SiteReady: TDateTime): String;
var
  sSRYear: String;
begin
  inherited;
  if SiteReady = 0 then 
  begin
    Result:= '';
    exit;
  end;

  sSRYear:= IntToStr(YearOf(SiteReady));
  sSRYear:= RightStr(sSRYear,2);  //07 instead of 2007

  if MonthOf(SiteReady) <= 3 then
    Result:= sSRYear + '-1'
  else if MonthOf(SiteReady) <= 6 then
    Result:= sSRYear + '-2'
  else if MonthOf(SiteReady) <= 9 then
    Result:= sSRYear + '-3'
  else
    Result:= sSRYear + '-4';
end;

procedure TfrmForcast.grdForcastDBTableView1CustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmForcast.grdForcastDBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = grdForcastDBTableView1Quarter then AAllow := False else AAllow := True;
end;

procedure TfrmForcast.UpdateTotals;
var
  sStatement: String;
  fTotal,
  Q1,
  Q2,
  Q3,
  Q4,
  Q5,
  Q6: Extended;
  Cursor: Pointer;
begin
  inherited;

  // aggregate the quarterly forecast estimate fields
  sStatement:= ('UPDATE Contractor SET [NextYearQ1Estimate] = ' + FloatToStr(Q1) + ', ' +
                '[NextYearQ2Estimate] = ' + FloatToStr(Q2) + ', [NextYearQ3Estimate] = ' +
                FloatToStr(Q3) + ', [NextYearQ4Estimate] = ' + FloatToStr(Q4) +
                ', [NextYearTotal] = ' + FloatToStr(fTotal) + ' WHERE Name = ''' +
                sContractor + '''');
  with dmLeads.ADOCommand1 do 
  begin 
    CommandText:= sStatement;
    Execute;
  end;

  // aggregate the annual sales_forecast fields       
  sStatement := 'UPDATE Contractor SET [20'+sYear+'_Sales_Forecast] =' 
                + FloatToStr(fTotal) + ' WHERE Name = ''' + sContractor + '''';

  with dmLeads.ADOCommand1 do 
  begin 
    CommandText:= sStatement;
    Execute;
  end;
  with dmLeads.qryContractor do 
  begin
    Close;
    Open;
  end;    // with
end;

procedure TfrmForcast.ExpandAll1Click(Sender: TObject);
begin
  inherited;
  grdForcastDBTableView1.ViewData.Expand(True);
end;

procedure TfrmForcast.CollapseAll1Click(Sender: TObject);
begin
  inherited;
  grdForcastDBTableView1.ViewData.Collapse(True);
end;

procedure TfrmForcast.Exit1Click(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmForcast.btnPostClick(Sender: TObject);
var
  I: Integer;
  bError: Boolean;
  lstErrors: TStringList;
  strErr: String;
begin
  inherited;
  Toolbar1.SetFocus;
  // validate data entry
  lstErrors := TStringList.Create;
  bError := False;
  strErr := '';
  if grdForcastDBTableView1Start_Date.EditValue = NULL then 
  begin
    bError := True;
    lstErrors.Add('Finalized Sales Date');
  end;  

  if grdForcastDBTableView1Amount.EditValue = NULL then 
  begin
    bError := True;
    lstErrors.Add('Amount');
  end;

  if bError then 
  begin
    for I := 0 to lstErrors.Count - 1 do
       if i = 0 then
         strErr := lstErrors[i]
       else
         strErr := strErr + ', ' + lstErrors[i];
    MessageDlg('You must fill in the below required fields:'+#13+#10+strErr, mtError, [mbOK], 0);
    exit;
  end;
    
  if (dmLeads.qryForcast.State = dsEdit) or (dmLeads.qryForcast.State = dsInsert) then dmLeads.qryForcast.Post;
//  UpdateTotals;
  CollapseAll1.Click;
end;

procedure TfrmForcast.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmLeads.qryForcast.Close;
  dmLeads.qryForcast.Open;
  CollapseAll1.Click;
end;

procedure TfrmForcast.btnContractorHistoryClick(Sender: TObject);
var
  frmContHistory: TfrmContractorHistory;
begin
  inherited;

  if not Assigned(frmContHistory) then frmContHistory := TfrmContractorHistory.Create(Self);

  with frmContHistory do
  begin
    Close;
    sContractor  := self.sContractor;
    grdForcastLevel1.GridView  := grdForcastDBTableView1;
    btnExpandGrid.Click;
    WindowState := wsNormal;
    Position    := poDesigned;
    Width       := Screen.Width;
    Height      := (Screen.WorkAreaHeight div 2);
    Top  := 0;
    Left := 0;
    ShowModal;
  end;    // with
  
  FreeAndNil(frmContHistory);
end;

procedure TfrmForcast.ForceQuit;
begin
  inherited;
  //close the form without checking that all fields have been filled out.
  bForceQuit := True;
  self.Close;
end;

procedure TfrmForcast.mitmAboutClick(Sender: TObject);
begin
  frmLeads.mitmAboutClick(Sender);
end;

end.





