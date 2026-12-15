import 'dart:async';
import 'dart:js_interop';
import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show AssetManifest, rootBundle;
import 'package:web/web.dart' as web;

import 'html_builder.dart';
import 'model_viewer.dart';

class ModelViewerState extends State<ModelViewer> {
  static Future<Set<String>>? _assetKeys;

  bool _isLoading = true;
  String _uniqueViewType = UniqueKey().toString();
  web.HTMLDivElement? htmlWebElement;
  bool firstDomLoad = true;

  @override
  void initState() {
    super.initState();
    unawaited(_generateModelViewerHtml());
  }

  @override
  void dispose() {
    htmlWebElement?.remove();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ModelViewer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.src != widget.src) {
      setState(() {
        _isLoading = true;
      });
      firstDomLoad = true;
      _uniqueViewType = UniqueKey().toString();
      unawaited(_generateModelViewerHtml());
    }
  }

  @override
  Widget build(final BuildContext context) {
    if (_isLoading) {
      return Container();
    } else {
      return HtmlElementView(
        viewType: 'model-viewer-html-$_uniqueViewType',
        onPlatformViewCreated: (id) async {
          if (firstDomLoad) {
            final event = web.CustomEvent('CustomDOMContentLoaded');
            await Future.delayed(Duration.zero);
            htmlWebElement?.dispatchEvent(event);
          }
        },
      );
    }
  }

  Future<Set<String>> _loadAssetKeys() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    return manifest.listAssets().toSet();
  }

  Future<String> _resolveModelSrc(String src) async {
    final uri = Uri.tryParse(src);
    if (uri == null || uri.hasScheme || src.startsWith('/')) {
      return src;
    }

    final keys = await (_assetKeys ??= _loadAssetKeys());
    const prefix = 'assets/';
    // Prefer a previously valid web URL when both interpretations exist.
    if (src.startsWith(prefix) && keys.contains(src.substring(prefix.length))) {
      return src;
    }

    return keys.contains(src) ? ui_web.assetManager.getAssetUrl(src) : src;
  }

  /// To generate the HTML code for using the model viewer.
  Future<void> _generateModelViewerHtml() async {
    final viewType = _uniqueViewType;
    final src = await _resolveModelSrc(widget.src);
    final htmlTemplate = await rootBundle.loadString(
        'packages/flutter_3d_controller/assets/model_viewer_template.html');

    if (!mounted || viewType != _uniqueViewType) {
      return;
    }
    final htmlStr = _buildHTML(htmlTemplate, src);

    ui_web.platformViewRegistry.registerViewFactory(
      'model-viewer-html-$_uniqueViewType',
      (viewId) {
        // Create a DivElement to hold the content
        final element = web.HTMLDivElement()
          ..style.border = 'none'
          ..style.height = '100%'
          ..style.width = '100%';

        element.innerHTML = htmlStr.toJS;

        // Create a ScriptElement to add custom JavaScript
        final scriptElement = web.HTMLScriptElement();
        scriptElement.type = 'text/javascript';
        scriptElement.textContent = widget.relatedJs;
        element.appendChild(scriptElement);

        element.addEventListener(
            'CustomDOMContentLoaded',
            (web.Event event) {
              final modelViewerElement = element.querySelector('#${widget.id}');
              modelViewerElement?.addEventListener(
                  'progress',
                  (web.CustomEvent mvEvent) {
                    final progress =
                        _ModelEventDetail(mvEvent.detail! as JSObject)
                                .totalProgress ??
                            0;
                    if (progress == 0 || progress == 1.0) {
                      return;
                    }
                    widget.onProgress?.call(progress);
                  }.toJS);
              modelViewerElement?.addEventListener(
                  'load',
                  (web.CustomEvent mvEvent) {
                    widget.onProgress?.call(1.0);
                    final detail =
                        _ModelEventDetail(mvEvent.detail! as JSObject);
                    widget.onLoad?.call(_jsString(detail.url));
                  }.toJS);
              modelViewerElement?.addEventListener(
                  'error',
                  (web.CustomEvent mvEvent) {
                    final detail =
                        _ModelEventDetail(mvEvent.detail! as JSObject);
                    widget.onError?.call(_jsString(detail.sourceError));
                  }.toJS);
              firstDomLoad = false;
            }.toJS);

        htmlWebElement = element;

        return element;
      },
    );

    setState(() => _isLoading = false);
  }

  String _buildHTML(String htmlTemplate, String src) {
    if (src.startsWith('file://')) {
      // Local file URL can't be used in Flutter web.
      debugPrint("file:// URL scheme can't be used in Flutter web.");
      throw ArgumentError("file:// URL scheme can't be used in Flutter web.");
    }

    return HTMLBuilder.build(
      htmlTemplate: htmlTemplate.replaceFirst(
        '<script type="module" src="model_viewer.min.js" defer></script>',
        '',
      ),
      // Attributes
      src: src,
      alt: widget.alt,
      poster: widget.poster,
      loading: widget.loading,
      reveal: widget.reveal,
      withCredentials: widget.withCredentials,
      // AR Attributes
      ar: widget.ar,
      arModes: widget.arModes,
      // arScale: widget.arScale,
      // arPlacement: widget.arPlacement,
      iosSrc: widget.iosSrc,
      xrEnvironment: widget.xrEnvironment,
      // Staing & Cameras Attributes
      cameraControls: widget.cameraControls,
      disablePan: widget.disablePan,
      disableTap: widget.disableTap,
      touchAction: widget.touchAction,
      disableZoom: widget.disableZoom,
      orbitSensitivity: widget.orbitSensitivity,
      autoRotate: widget.autoRotate,
      autoRotateDelay: widget.autoRotateDelay,
      rotationPerSecond: widget.rotationPerSecond,
      interactionPrompt: widget.interactionPrompt,
      interactionPromptStyle: widget.interactionPromptStyle,
      interactionPromptThreshold: widget.interactionPromptThreshold,
      cameraOrbit: widget.cameraOrbit,
      cameraTarget: widget.cameraTarget,
      fieldOfView: widget.fieldOfView,
      maxCameraOrbit: widget.maxCameraOrbit,
      minCameraOrbit: widget.minCameraOrbit,
      maxFieldOfView: widget.maxFieldOfView,
      minFieldOfView: widget.minFieldOfView,
      interpolationDecay: widget.interpolationDecay,
      // Lighting & Env Attributes
      skyboxImage: widget.skyboxImage,
      environmentImage: widget.environmentImage,
      exposure: widget.exposure,
      shadowIntensity: widget.shadowIntensity,
      shadowSoftness: widget.shadowSoftness,
      // Animation Attributes
      animationName: widget.animationName,
      animationCrossfadeDuration: widget.animationCrossfadeDuration,
      autoPlay: widget.autoPlay,
      // Materials & Scene Attributes
      variantName: widget.variantName,
      orientation: widget.orientation,
      scale: widget.scale,

      // CSS Styles
      backgroundColor: widget.backgroundColor,
      // Default progress bar color
      progressBarColor: widget.progressBarColor,

      // Annotations CSS
      minHotspotOpacity: widget.minHotspotOpacity,
      maxHotspotOpacity: widget.maxHotspotOpacity,

      // Others
      innerModelViewerHtml: widget.innerModelViewerHtml,
      relatedCss: widget.relatedCss,
      //relatedJs: widget.relatedJs,
      id: widget.id,
      debugLogging: widget.debugLogging,
    );
  }
}

extension type _ModelEventDetail(JSObject _) implements JSObject {
  external double? get totalProgress;
  external JSAny? get url;
  external JSAny? get sourceError;
}

@JS('String')
external String _jsString(JSAny? value);
