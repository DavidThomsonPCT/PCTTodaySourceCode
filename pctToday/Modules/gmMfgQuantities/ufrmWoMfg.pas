unit ufrmWoMfg;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxControls,
  cxContainer, cxEdit, cxLabel, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ToolWin, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView, cxGrid,
  cxTextEdit, cxCalendar, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, cxCheckBox, cxMemo, cxDBLookupComboBox, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.StrUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxCore, cxDateUtils, cxMaskEdit, cxDropDownEdit,
  Vcl.StdCtrls, Vcl.AppEvnts, dxUIAClasses, Data.Win.ADODB;

type
  TfrmWoMfg = class(TForm)
    grdWorkOrders: TcxGrid;
    tvWorkOrders: TcxGridDBBandedTableView;
    lvWorkOrders: TcxGridLevel;
    tvWorkOrdersID: TcxGridDBBandedColumn;
    tvWorkOrderswonum: TcxGridDBBandedColumn;
    tvWorkOrdersjobnum: TcxGridDBBandedColumn;
    tvWorkOrderspart: TcxGridDBBandedColumn;
    tvWorkOrdersQuantity: TcxGridDBBandedColumn;
    tvWorkOrdersParts: TcxGridDBBandedColumn;
    tvWorkOrdersWood_Type: TcxGridDBBandedColumn;
    tvWorkOrdersFinish_Type: TcxGridDBBandedColumn;
    tvWorkOrdersFinish_Color: TcxGridDBBandedColumn;
    tvWorkOrdersMfgDate: TcxGridDBBandedColumn;
    tvWorkOrdersmfg_commitdate: TcxGridDBBandedColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvWorkOrdersMfgNeeded: TcxGridDBBandedColumn;
    tvWorkOrdersFinishDate: TcxGridDBBandedColumn;
    tvWorkOrdersFinishNeeded: TcxGridDBBandedColumn;
    tvWorkOrdersReceived: TcxGridDBBandedColumn;
    tvWorkOrdersEngineered: TcxGridDBBandedColumn;
    tvWorkOrdersManufactured: TcxGridDBBandedColumn;
    tvWorkOrdersFinished: TcxGridDBBandedColumn;
    tvWorkOrdersCompleted: TcxGridDBBandedColumn;
    tvWorkOrdersType: TcxGridDBBandedColumn;
    tvWorkOrdersCategory: TcxGridDBBandedColumn;
    tvWorkOrdersJobID: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInBy: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInDate: TcxGridDBBandedColumn;
    tvWorkOrdersPartsComment: TcxGridDBBandedColumn;
    tvWorkOrdersQADate: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInDate_Comp: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInBy_Comp: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateDate_Comp: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateBy_Comp: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInDate_Mfg: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInBy_Mfg: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateDate_Mfg: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateBy_Mfg: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInDate_Fin: TcxGridDBBandedColumn;
    tvWorkOrdersLoggedInBy_Fin: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateDate_Fin: TcxGridDBBandedColumn;
    tvWorkOrdersLastUpdateBy_Fin: TcxGridDBBandedColumn;
    tvWorkOrdersMfgNotes: TcxGridDBBandedColumn;
    tvWorkOrdersFinishNotes: TcxGridDBBandedColumn;
    gvPunchDelCompleteDate: TcxGridDBBandedColumn;
    gvPunchInstCompleteDate: TcxGridDBBandedColumn;
    tvWorkOrdersMasterSchedule_Comment: TcxGridDBBandedColumn;
    tvWorkOrderswoClass: TcxGridDBBandedColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    lblDate: TcxLabel;
    Label1: TLabel;
    edtCompleteDate: TcxDateEdit;
    qryTodayPlus3: TADODataSet;
    qryWorkOrders: TADODataSet;
    dsWorkOrders: TDataSource;
    updWorkOrders: TADOCommand;
    tvWorkOrdersCompletedDate: TcxGridDBBandedColumn;
    qryDates: TADODataSet;
    qryCategory: TADODataSet;
    dsCategory: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure tvWorkOrdersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWorkOrdersCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvWorkOrdersMfgCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWorkOrdersFinishCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWorkOrdersQACompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWorkOrdersMfgCompleteGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvWorkOrdersFinishCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvWorkOrdersQACompleteGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvWorkOrdersMfgCompletePropertiesChange(Sender: TObject);
    procedure tvWorkOrdersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    swoMfgToday, swoFinishToday, swoCompleteToday: String;
    FDepartment: string;
    { Private declarations }
  public
    { Public declarations }
    property Department: string read FDepartment write FDepartment;
  end;

var
  frmWoMfg: TfrmWoMfg;

implementation

uses ufrmMfgQuantities, udmMfgQuantities, uGridOperations, uGasBinder,
    ufrmWOIFinishNotes, ufrmWOIMfgNotes, ufrmWOIPartsComment;

{$R *.dfm}

procedure TfrmWoMfg.FormShow(Sender: TObject);
var
  sTodayPlus3: String;
begin
  qryDates.Close;
  qryDates.Open;
  qryDates.First;
  swoCompleteToday := DateToStr(qryDates.FieldByName('CalendarDays').AsDateTime);
  qryDates.Next;
  swoFinishToday := DateToStr(qryDates.FieldByName('CalendarDays').AsDateTime);
  qryDates.Next;
  swoMfgToday := DateToStr(qryDates.FieldByName('CalendarDays').AsDateTime);
  qryDates.Close;

  qryTodayPlus3.Close;
  qryTodayPlus3.Open;
  if qryTodayPlus3.RecordCount = 1 then
    sTodayPlus3 := qryTodayPlus3.FieldByName('CalendarDate').AsString;
  qryTodayPlus3.Close;

  tvWorkOrdersType.Visible := False;

  with tvWorkOrders.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    addItem(nil,tvWorkOrdersCompletedDate, foEqual, NULL, 'NULL');
    addItem(nil,tvWorkOrdersmfg_commitdate, foLessEqual, sTodayPlus3, sTodayPlus3);
    if Length(FDepartment) > 0 then
      addItem(nil,tvWorkOrdersFinish_Type, foNotEqual, 'None', 'None');
//    addItem(nil,tvWorkOrdersQADate, foEqual, NULL, 'NULL');
    Active := True;
  end;

  qryCategory.Close;
  qryCategory.Open;

  qryWorkOrders.Close;
  qryWorkOrders.Open;

  edtCompleteDate.Date := Now;
  SaveGridToRegistry(tvWorkOrders);
  PCTExpandAll1.Click;
end;

procedure TfrmWoMfg.tvWorkOrdersCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iItemIndex : Integer;
  sID, sMfg, sFinish, sQA, sBy, sType, sSQL, sJobID, sWoNum : String;
  frmWOIFinishNotes: TfrmWOIFinishNotes;
  frmWOIMfgNotes: TfrmWOIMfgNotes;
  FBookMark : TBookmark;
begin
  if tvWorkOrders.Controller.SelectedRecordCount < 1 then exit;

  AHandled := True;
  if AButton = mbLeft then
  begin
    iItemIndex  := ACellViewInfo.Item.Index;
    sID         := tvWorkOrders.DataController.GetValue(tvWorkOrders.Controller.SelectedRecords[0].RecordIndex, tvWorkOrdersID.Index);
    sType       := tvWorkOrders.DataController.GetValue(tvWorkOrders.Controller.SelectedRecords[0].RecordIndex, tvWorkOrdersType.Index);
    sJobID      := frmMfgQuantities.VarNullToString(tvWorkOrders.DataController.GetValue(tvWorkOrders.Controller.SelectedRecords[0].RecordIndex, tvWorkOrdersJobID.Index));
    sWoNum      := frmMfgQuantities.VarNullToString(tvWorkOrders.DataController.GetValue(tvWorkOrders.Controller.SelectedRecords[0].RecordIndex, tvWorkOrderswonum.Index));
    if ((UpperCase(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'MFGDATE') or
         (UpperCase(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'FINISHDATE') or
          (UpperCase(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'QADATE') or
            (UpperCase(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'FINISHNOTES') or
              (UpperCase(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'MFGNOTES') or
               (UpperCase(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'PARTSCOMMENT')) then
    begin
      Screen.Cursor := crSQLWait;
      if ((UpperCase(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'MFGDATE')) then
      begin
        try
          with dmMfgQuantities.qrySearch do
          begin
            Close;
            Sql.Clear;
            Sql.Add('SELECT * FROM Workorder_Instructions WHERE ID = '''+sID+''' ');
            Open;
            sMfg := frmMfgQuantities.VarNullToString(FieldValues['MfgDate']);
            sBy  := frmMfgQuantities.VarNullToString(FieldValues['LoggedInBy_Mfg']);
            if sMfg = '' then
            begin
              updWorkOrders.CommandText :=
                'UPDATE Workorder_Instructions SET MfgDate = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sID+''' ';
              updWorkOrders.Execute;
            end;
            if sMfg <> '' then
            begin
              updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET MfgDate = NULL WHERE ID = '''+sID+''' ';
              updWorkOrders.Execute;
            end;
          end;
          //auto post 100% if parts are complete
          if (sType = 'Shop') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              Sql.Clear;
              Sql.Add('SELECT * ');
              Sql.Add('FROM Workorder_Instructions ');
              Sql.Add('WHERE wonum = '''+sWoNum+''' AND MfgDate is NULL AND Category <> ''Instructions'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE Workorders SET Manufactured = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE Workorders SET Manufactured = NULL WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end;

          if (sType = 'Delivery') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              Sql.Clear;
              Sql.Add('SELECT * ');
              Sql.Add('FROM Workorder_Instructions ');
              Sql.Add('WHERE wonum = '''+sWoNum+''' AND MfgDate is NULL AND Category <> ''Instructions'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE Workorders SET Manufactured = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE Workorders SET Manufactured = NULL WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end;

          if (sType = 'Install') then
          begin
          with dmMfgQuantities.qrySearch do
            begin
              Close;
              Sql.Clear;
              Sql.Add('SELECT * ');
              Sql.Add('FROM Workorder_Instructions ');
              Sql.Add('WHERE wonum = '''+sWoNum+''' AND MfgDate is NULL AND Category <> ''Instructions'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE Workorders SET Manufactured = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE Workorders SET Manufactured = NULL WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end;

          if (sType = 'Punchlist') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              Sql.Clear;
              Sql.Add('SELECT * ');
              Sql.Add('FROM Workorder_Instructions ');
              Sql.Add('WHERE wonum = '''+sWoNum+''' AND MfgDate is NULL AND Category <> ''Instructions'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE Workorders SET Manufactured = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE Workorders SET Manufactured = NULL WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end;

          if (sType = 'Punch List') OR (sType = 'Delivery Punch List') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              sql.Clear;
              sql.Add('SELECT * FROM Workorder_Instructions WHERE JobID = '''+sJobID+''' and MfgDate is NULL and Category <> ''Instructions'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE PCJobData SET woManufactured = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sJobID+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE PCJobData SET woManufactured = NULL WHERE ID = '''+sJobID+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end;

          if (sType = 'Customer Service') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              sql.Clear;
              sql.Add('SELECT * FROM Workorder_Instructions WHERE wonum = '''+sWoNum+''' and MfgDate is NULL and Category <> ''Instructions'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE Workorder SET woManufactured = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE wonum = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE Workorder SET woManufactured = NULL WHERE wonum = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end; //end auto-post
        finally
        if sBy = '' then
        begin
          updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET LoggedInDate_Mfg = '''+DateTimeToStr(edtCompleteDate.Date)+''', LoggedInBy_Mfg = '''+gasBinder.UserID+''' WHERE ID = '''+sID+''' ';
          updWorkOrders.Execute;
        end;
        if sBy <> '' then
          begin
            updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET LastUpdateDate_Mfg = '''+DateTimeToStr(edtCompleteDate.Date)+''', LastUpdateBy_Mfg = '''+gasBinder.UserID+''' WHERE ID = '''+sID+''' ';
            updWorkOrders.Execute;
          end;
        end;
      end
      else
      if ((UpperCase(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'FINISHDATE')) then
      begin
        try
          with dmMfgQuantities.qrySearch do
          begin
            Close;
            Sql.Clear;
            Sql.Add('SELECT * FROM Workorder_Instructions WHERE ID = '''+sID+''' ');
            Open;
            sFinish  := frmMfgQuantities.VarNullToString(FieldValues['FinishDate']);
            sBy      := frmMfgQuantities.VarNullToString(FieldValues['LoggedInBy_Fin']);
            if sFinish = '' then
            begin
//              updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET FinishDate = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sID+''' ';
              updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET FinishDate = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sID+''' ';
              updWorkOrders.Execute;
            end;
            if sFinish <> '' then
            begin
              updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET FinishDate = NULL WHERE ID = '''+sID+''' ';
              updWorkOrders.Execute;
            end;
          end;
          //auto post 100% if parts are complete
          if (sType = 'Shop') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              Sql.Clear;
              Sql.Add('SELECT * ');
              Sql.Add('FROM Workorder_Instructions ');
              Sql.Add('WHERE wonum = '''+sWoNum+''' AND FinishDate is NULL AND Category <> ''Instructions'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE Workorders SET Finished = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE Workorders SET Finished = NULL WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end;

          if (sType = 'Delivery') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              Sql.Clear;
              Sql.Add('SELECT * ');
              Sql.Add('FROM Workorder_Instructions ');
              Sql.Add('WHERE wonum = '''+sWoNum+''' AND FinishDate is NULL AND Category <> ''Instructions'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE Workorders SET Finished = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE Workorders SET Finished = NULL WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end;

          if (sType = 'Install') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              Sql.Clear;
              Sql.Add('SELECT * ');
              Sql.Add('FROM Workorder_Instructions ');
              Sql.Add('WHERE wonum = '''+sWoNum+''' AND FinishDate is NULL AND Category <> ''Instructions'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE Workorders SET Finished = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE Workorders SET Finished = NULL WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end;

          if (sType = 'Punchlist') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              Sql.Clear;
              Sql.Add('SELECT * ');
              Sql.Add('FROM Workorder_Instructions ');
              Sql.Add('WHERE wonum = '''+sWoNum+''' AND FinishDate is NULL AND Category <> ''Instructions'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE Workorders SET Finished = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE Workorders SET Finished = NULL WHERE ID = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end;

          if (sType = 'Delivery Punch List') OR (sType = 'Punch List') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              sql.Clear;
              sql.Add('SELECT * FROM Workorder_Instructions WHERE JobID = '''+sJobID+''' and FinishDate is NULL and Finish_Type <> ''None'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE PCJobData SET woFinished = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sJobID+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE PCJobData SET woFinished = NULL WHERE ID = '''+sJobID+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end;

          if (sType = 'Customer Service') then
          begin
            with dmMfgQuantities.qrySearch do
            begin
              Close;
              sql.Clear;
              sql.Add('SELECT * FROM Workorder_Instructions WHERE wonum = '''+sWoNum+''' and FinishDate is NULL and Finish_Type <> ''None'' ');
              Open;
              if RecordCount < 1 then
              begin
                sSql := 'UPDATE Workorder SET woFinished = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE wonum = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end
              else
              begin
                sSql := 'UPDATE Workorder SET woFinished = NULL WHERE wonum = '''+sWoNum+''' ';
                updWorkOrders.CommandText := sSql;
                updWorkOrders.Execute;
              end;
            end;
          end; //end auto-post
        finally
          if sBy = '' then
          begin
            updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET LoggedInDate_Fin = '''+DateTimeToStr(edtCompleteDate.Date)+''', LoggedInBy_Fin = '''+gasBinder.UserID+''' WHERE ID = '''+sID+''' ';
            updWorkOrders.Execute;
          end;
          if sBy <> '' then
           begin
              updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET LastUpdateDate_Fin = '''+DateTimeToStr(edtCompleteDate.Date)+''', LastUpdateBy_Fin = '''+gasBinder.UserID+''' WHERE ID = '''+sID+''' ';
              updWorkOrders.Execute;
           end;
        end;
      end
      else
      if ((UpperCase(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'QADATE')) then
      begin
        try
          with dmMfgQuantities.qrySearch do
          begin
            Close;
            Sql.Clear;
            Sql.Add('SELECT * FROM Workorder_Instructions WHERE ID = '''+sID+''' ');
            Open;
            sQA  := frmMfgQuantities.VarNullToString(FieldValues['QADate']);
            sBy  := frmMfgQuantities.VarNullToString(FieldValues['LoggedInBy_Comp']);
            if sQA = '' then
            begin
              updWorkOrders.CommandText :=
                'UPDATE Workorder_Instructions SET QADate = '''+DateTimeToStr(edtCompleteDate.Date)+''' WHERE ID = '''+sID+''' ';
              updWorkOrders.Execute;
            end;
            if sQA <> '' then
            begin
              updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET QADate = NULL WHERE ID = '''+sID+''' ';
              updWorkOrders.Execute;
            end;
          end;
        finally
          if sBy = '' then
          begin
            updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET LoggedInDate_Comp = '''+DateTimeToStr(edtCompleteDate.Date)+''', LoggedInBy_Comp = '''+gasBinder.UserID+''' WHERE ID = '''+sID+''' ';
            updWorkOrders.Execute;
          end;
          if sBy <> '' then
          begin
            updWorkOrders.CommandText := 'UPDATE Workorder_Instructions SET LastUpdateDate_Comp = '''+DateTimeToStr(edtCompleteDate.Date)+''', LastUpdateBy_Comp = '''+gasBinder.UserID+''' WHERE ID = '''+sID+''' ';
            updWorkOrders.Execute;
          end;
        end;
      end

      else
      if ContainsText(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName,'PartsComment') then
      begin
        FBookMark := TcxGridDBBandedTableView(grdWorkOrders.ActiveView).DataController.DataSet.BookMark;
        frmWOIPartsComment := TfrmWOIPartsComment.Create(Self);
        try
          frmWOIPartsComment.ID := StrToIntDEF(sID,-1);
          frmWOIPartsComment.ShowModal;
        finally
          frmWOIPartsComment.Release;
          btnRefresh.Click;
          TcxGridDBBandedTableView(grdWorkOrders.ActiveView).DataController.DataSet.BookMark := FBookMark;
        end;
      end

      else
      if ContainsText(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName,'FinishNotes') then
      begin
        FBookMark := TcxGridDBBandedTableView(grdWorkOrders.ActiveView).DataController.DataSet.BookMark;
        frmWOIFinishNotes := TfrmWOIFinishNotes.Create(Self);
        try
          frmWOIFinishNotes.ID := StrToIntDEF(sID,-1);
          frmWOIFinishNotes.ShowModal;
        finally
          frmWOIFinishNotes.Release;
          btnRefresh.Click;
          TcxGridDBBandedTableView(grdWorkOrders.ActiveView).DataController.DataSet.BookMark := FBookMark;
        end;
      end
      else
      if ContainsText(TcxGridDBBandedTableView(Sender).Columns[iItemIndex].DataBinding.FieldName,'MfgNotes') then
      begin
        FBookMark := TcxGridDBBandedTableView(grdWorkOrders.ActiveView).DataController.DataSet.BookMark;
        frmWOIMfgNotes := TfrmWOIMfgNotes.Create(Self);
        try
          frmWOIMfgNotes.ID := StrToIntDEF(sID,-1);
          frmWOIMfgNotes.ShowModal;
        finally
          frmWOIMfgNotes.Release;
          btnRefresh.Click;
          TcxGridDBBandedTableView(grdWorkOrders.ActiveView).DataController.DataSet.BookMark := FBookMark;
        end;
      end;

      btnRefresh.Click;
      PCTExpandAll1.Click;
//      dmMfgQuantities.qryWorkorders.Close;
//      dmMfgQuantities.qryWorkorders.Open;
      tvWorkOrders.DataController.DataSet.Locate('ID', sID,[]);
      frmMfgQuantities.PCTExpandAll1.Click;
    end;   //LEFT CLICK
  end;   //COLUMN NAME
  Screen.Cursor := crDefault;
end;

procedure TfrmWoMfg.tvWorkOrdersCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWoMfg.tvWorkOrdersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if ((AItem = tvWorkOrdersMfgDate) or
       (AItem = tvWorkOrdersFinishDate) or
        (AItem = tvWorkOrdersQADate) or
         (AItem = tvWorkOrdersMfgNotes) or
          (AItem = tvWorkOrdersFinishNotes) or
           (AItem = tvWorkOrdersPartsComment)) then
  AAllow := True;
end;

procedure TfrmWoMfg.tvWorkOrdersFinishCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if (ARecord.Values[tvWorkOrdersFinishDate.Index] <> '') then AText := 'True';
end;

procedure TfrmWoMfg.tvWorkOrdersMfgCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if (ARecord.Values[tvWorkOrdersMfgDate.Index] <> '') then AText := 'True';
end;

procedure TfrmWoMfg.tvWorkOrdersMfgCompletePropertiesChange(Sender: TObject);
var
  sID, sCompleteDate : String;
begin
  sID := tvWorkOrders.DataController.GetValue(tvWorkOrders.Controller.SelectedRecords[0].RecordIndex, tvWorkOrdersID.Index);
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM workorder_Instructions WHERE ID = '''+sID+''' ');
    Open;
    sCompleteDate :=  frmMfgQuantities.VarNullToString(DateToStr(FieldValues['MfgDate']));

    if sCompleteDate = '' then
    begin
        updWorkOrders.CommandText :=
          'UPDATE Workorder_Instructions SET MfgDate = '''+DateToStr(Now)+''' WHERE ID = '''+sID+''' ';
        updWorkOrders.Execute;
        end;
    if sCompleteDate <> '' then
    begin
        updWorkOrders.CommandText :=
          'UPDATE Workorder_Instructions SET MfgComplete = NULL, MfgDate = NULL, LoggedInDate_Mfg = NULL WHERE ID = '''+sID+''' ';
        updWorkOrders.Execute;
        end;
    end;
end;

procedure TfrmWoMfg.tvWorkOrdersQACompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if (ARecord.Values[tvWorkOrdersQADate.Index] <> '') then AText := 'True';
end;

procedure TfrmWoMfg.tvWorkOrdersMfgCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  //CURRENT
  if (ARecord.Values[tvWorkOrdersmfg_commitdate.Index] = swoMfgToday) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if (ARecord.Values[tvWorkOrdersmfg_commitdate.Index] < swoMfgToday) and
      (ARecord.Values[tvWorkOrdersMfgDate.Index] = NULL) then
    AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmWoMfg.tvWorkOrdersQACompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  //CURRENT
  if (ARecord.Values[tvWorkOrdersmfg_commitdate.Index] = swoCompleteToday) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if (ARecord.Values[tvWorkOrdersmfg_commitdate.Index] < swoCompleteToday) and
       (ARecord.Values[tvWorkOrdersQADate.Index] = NULL) then
    AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmWoMfg.tvWorkOrdersFinishCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  //CURRENT
  if (ARecord.Values[tvWorkOrdersmfg_commitdate.Index] = swoFinishToday) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if (ARecord.Values[tvWorkOrdersmfg_commitdate.Index] < swoFinishToday) and
      (ARecord.Values[tvWorkOrdersFinishDate.Index] = NULL) then
    AStyle := dmMfgQuantities.cxStyle1;
end;

end.
