# SimpleBaseLib4Pascal
> 아띠 스튜디오 패키지로 만든 SimpleBaseLib4Pascal

바이트를 글자로 바꾸고 되돌리는 유닛 모음입니다. Base16, Base32, Base36, Base45, Base58, Base62, Base64, Base85 등이 있습니다. 화면이 없는 프로그램과 리눅스 서버에서도 쓸 수 있습니다.

소스는 [SimpleBaseLib4Pascal](https://github.com/Xor-el/SimpleBaseLib4Pascal) 2.9에서 가져왔고, 유닛은 고치지 않았습니다. SimpleBaseLib4Pascal 프로젝트가 만든 공식 패키지는 아닙니다.

[CryptoLib4Pascal](https://github.com/SaAkSin/cryptolib4pascal) 패키지가 이 패키지를 씁니다.

## 설치

아띠 스튜디오에서 프로젝트를 열고 **Project > Add Package...**에 `saaksin/simplebaselib4pascal`을 적습니다. 터미널에서는 이렇게 합니다.

```sh
arti add saaksin/simplebaselib4pascal
```

## 사용 예

```pascal
uses
  SysUtils, SbpBase58, SbpBase64;

var
  Bytes: TBytes;

Bytes := TEncoding.UTF8.GetBytes(UnicodeString('아띠 스튜디오'));
WriteLn(TBase64.Default.Encode(Bytes)); // 7JWE652gIOyKpO2KnOuUlOyYpA==
WriteLn(TBase64.Url.Encode(Bytes));     // 웹 주소에 쓸 수 있는 글자로
Bytes := TBase58.Bitcoin.Decode('kK5VEv2qyKncht8c8opXKRQiM1');
```

## 원본과 다른 점

`SimpleBaseLib/src`의 유닛을 `src`에 그대로 넣었습니다. Delphi와 Lazarus의 프로젝트 파일(`Packages`)과 원본의 시험은 넣지 않았습니다.

## 버전

버전의 앞 두 자리는 SimpleBaseLib4Pascal의 버전과 같습니다. `2.9.0`에는 2.9의 소스가 들어 있습니다. 이 패키지에서만 고친 것이 있으면 마지막 자리를 올립니다.

새 버전을 가져올 때는 이렇게 합니다.

```sh
scripts/update.sh 2.9
git diff
tests/run.sh
tests/upstream.sh 2.9
```

## 시험

Free Pascal 3.2.4가 필요합니다. 모든 유닛을 아띠 스튜디오와 같은 옵션으로 컴파일하고, 한글 문자열을 바꾼 결과를 Python으로 계산한 값과 비교합니다.

```sh
tests/run.sh
```

`tests/upstream.sh 2.9`는 SimpleBaseLib4Pascal의 시험 239개를 내려받아 이 패키지의 유닛으로 실행합니다.

## 라이선스

원본과 같은 [MIT](LICENSE)입니다. 프로그램을 배포할 때 이 라이선스 글을 함께 넣어야 합니다. 저작권은 Ugochukwu Mmaduekwe에게 있습니다. 이 저장소에서 더한 스크립트와 시험도 같은 라이선스입니다.
