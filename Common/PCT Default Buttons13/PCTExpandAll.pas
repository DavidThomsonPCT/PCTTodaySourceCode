unit PCTExpandAll;

interface

uses
  SysUtils, Classes, Controls, ToolWin, ComCtrls, cxGrid,
  cxGridCustomTableView, cxGridDBTableView, dialogs, DB;

type
  TPCTExpandAll = class(TToolButton)
  private
    { Private declarations }
    FcxGrid: TcxGrid;
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    procedure Click; override;
  published
    { Published declarations }
    property GridLink: TcxGrid read FcxGrid write FcxGrid;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PCT Components', [TPCTExpandAll]);
end;

{ PCTRefreshButton }

procedure TPCTExpandAll.Click;

begin   
  inherited;
  if FcxGrid = nil then begin
    MessageDlg('No grid specified',mtError,[mbOK],0);
    exit;
  end;

  if FcxGrid.FocusedView = nil then
    exit;

  with TcxGridDBTableView(FcxGrid.FocusedView).DataController.DataSet do begin
    if (State = dsEdit) or (State = dsInsert) then begin
      MessageDlg('Please finish making changes to the grid and post your data before expanding groups.', mtError, [mbOK], 0);
      exit;
    end;
  end;

  TcxGridDBTableView(FcxGrid.FocusedView).ViewData.Expand(True);
end;

constructor TPCTExpandAll.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ShowHint:= True;
  Hint:= 'Expand All Groups';
end;

end.

