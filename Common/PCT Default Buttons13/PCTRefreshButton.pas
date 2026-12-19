unit PCTRefreshButton;

interface

uses
  SysUtils, Classes, Controls, ToolWin, ComCtrls, cxGrid,
  cxGridCustomTableView, cxGridDBTableView, dialogs, DB;

type
  TRefreshKind = (rkNone, rkCollapseAll, rkExpandAll, rkSaveSettings);

  TPCTRefreshButton = class(TToolButton)
  private
    { Private declarations }
    FcxGrid: TcxGrid;
    FAfterRefresh: TRefreshKind;
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    procedure Click; override;
  published
    { Published declarations }
    property GridLink: TcxGrid read FcxGrid write FcxGrid;
    property AfterRefresh: TRefreshKind read FAfterRefresh write FAfterRefresh Default rkSaveSettings;
  end;

procedure Register;

implementation

uses cxData, Forms, PCTGridOperations;

procedure Register;
begin
  RegisterComponents('PCT Components', [TPCTRefreshButton]);
end;

{ PCTRefreshButton }

procedure TPCTRefreshButton.Click;
var
  FGridStatus: TcxGridStatus;
  TempCursor: TCursor;
begin
  inherited;
  if FcxGrid = nil then begin
    MessageDlg('No grid specified',mtError,[mbOK],0);
    exit;
  end;

  if FcxGrid.FocusedView = nil then
    exit;

  try
    TempCursor:= Screen.Cursor;
    Screen.Cursor:= crSQLWait;
    FGridStatus:= TcxGridStatus.Create(TcxGridDBTableView(FcxGrid.FocusedView));

    with TcxGridDBTableView(FcxGrid.FocusedView).DataController.DataSet do begin
      if (State = dsEdit) or (State = dsInsert) then begin
        MessageDlg('Please finish making changes to the grid and post your data before refreshing.', mtError, [mbOK], 0);
        exit;
      end;
      Close;
      Open;
    end;

    case FAfterRefresh of
      rkNone: exit;
      rkCollapseAll: TcxGridDBTableView(FcxGrid.FocusedView).ViewData.Collapse(True);
      rkExpandAll: TcxGridDBTableView(FcxGrid.FocusedView).ViewData.Expand(True);
      rkSaveSettings: FGridStatus.Restore(TcxGridDBTableView(FcxGrid.FocusedView));
    end;

  finally
    if FGridStatus <> nil then
      FGridStatus.Free;
    Screen.Cursor:= TempCursor;
  end;      
end;

constructor TPCTRefreshButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner); 
  ShowHint:= True;
  Hint:= 'Refresh Grid';
  FAfterRefresh:= rkSaveSettings;
end;


end.
