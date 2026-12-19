unit PCTPrint;

interface

uses
  SysUtils, Classes, Controls, ToolWin, ComCtrls, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns,  dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, dialogs;

type
  TPCTPrint = class(TToolButton)
  private
    { Private declarations }
    FdxPrinter: TdxComponentPrinter;
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    procedure Click; override;
  published
    { Published declarations }
    property dxPrinter: TdxComponentPrinter read FdxPrinter write FdxPrinter;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PCT Components', [TPCTPrint]);
end;

{ PCTRefreshButton }

procedure TPCTPrint.Click;

begin   
  if FdxPrinter = nil then begin
    MessageDlg('No printer link specified',mtError,[mbOK],0);
    exit;
  end;

  FdxPrinter.Print(True, nil, nil);

  inherited;
end;

constructor TPCTPrint.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ShowHint:= True;
  Hint:= 'Print';
end;

end.

