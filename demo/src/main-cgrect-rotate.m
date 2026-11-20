#import "import.h"


//
// Visual test for CGRectRotate: the returned bounding box must stay centred on
// the rect's own centre while it grows and shrinks through the rotation.
//
// The yellow rect is the subject, the green rect is CGRectRotate( rect, factor)
// and the red dot is the centre of the subject. The green box has to stay
// concentric with the dot at every angle - a negated-centre pivot makes it
// wander off by 2 * (R(c) - c) instead, which is clearly visible once the rect
// is not centred on the canvas.
//
static BOOL   drawStuff( CGGraphicsLayer *layer, CGContext *context)
{
   CGRect   canvas;
   CGRect   rect;
   CGRect   rotated;
   float    factor;

   canvas = [layer canvas];

   CGContextBeginPath( context);
   CGContextRect( context, canvas);
   CGContextFillColor( context, CGColorMakeLightGray());
   CGContextFill( context);

   // deliberately off-centre, so a pivot error cannot hide
   rect = CGRectMake( 40, 30, 260, 180);

   factor  = ([context numberOfFrames] % 120) / 120.0f;
   rotated = CGRectRotate( rect, factor);

   CGContextStrokeRectWithColor( context, rect, 2.0, CGColorMakeYellow());
   CGContextStrokeRectWithColor( context, rotated, 2.0, CGColorMakeGreen());

   CGContextFillCircleWithColor( context,
                                 CACircleMakeWithCenterAndRadius( CGRectGetCenterPoint( rect), 5.0),
                                 CGColorMakeRed());
   return( YES);
}


int   main( int argc, char *argv[])
{
   return( UIApplicationRunDrawCallbackHz( (CGGraphicsLayerDrawCallback_t *) drawStuff,
                                           CGSizeMake( 640, 400),
                                           NULL,
                                           60.0f));
}
