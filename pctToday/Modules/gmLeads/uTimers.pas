//GASBinder has problems with TTimers, so this data module must not be GASBinder enabled.  Use this
//for any timers needed on GASBinder enabled forms.
unit uTimers;

interface

uses
  SysUtils, Classes, ExtCtrls;

type
  TdmTimers = class(TDataModule)
    tmrForcastBtn: TTimer;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTimers: TdmTimers;

implementation

uses
  ufrmLeadsDataEntry;

{$R *.dfm}

end.
