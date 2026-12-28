import 'dart:typed_data';

import 'package:zcodec/src/deflate.dart';

/// Optional whole-buffer operations. The container codecs own framing and limits.
///
/// Install per isolate. Null retains dependency-free Dart behavior, including
/// while preparing native build inputs. Backends must reject corrupt data and
/// enforce the output limit before writing beyond it.
abstract interface class ZCodecBackend {
  /// Current isolate's backend, or null for portable operation.
  static ZCodecBackend? current;

  /// Encodes one complete raw DEFLATE stream.
  Uint8List deflate(Uint8List bytes, {required int level});

  /// Returns one raw stream and its exact compressed byte count.
  DeflateDecodeResult inflate(Uint8List bytes, {required int maxOutputBytes});

  /// Encodes a Zstandard frame using the requested checksum policy.
  Uint8List compressZstd(Uint8List bytes, {required int level, required bool checksum});

  /// Decodes all concatenated frames under aggregate and per-frame ceilings.
  Uint8List decompressZstd(Uint8List bytes, {required int maxOutputBytes, required int maxWindowBytes});
}
