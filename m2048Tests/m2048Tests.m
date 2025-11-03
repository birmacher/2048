//
//  m2048Tests.m
//  m2048Tests
//
//  Created by Danqing on 3/16/14.
//  Copyright (c) 2014 Danqing. All rights reserved.
//

#import <XCTest/XCTest.h>
#import "M2GameManager.h"
#import "M2Grid.h"
#import "M2Tile.h"
#import "M2Scene.h"
#import "M2GlobalState.h"


@interface m2048Tests : XCTestCase

@end

@implementation m2048Tests

- (void)setUp
{
    [super setUp];
    // Put setup code here. This method is called before the invocation of each test method in the class.
    [M2GlobalState state];
}

- (void)tearDown
{
    // Put teardown code here. This method is called after the invocation of each test method in the class.
    [super tearDown];
}

- (void)testExample
{
}

- (void)testMoveTileWithoutMergeShouldNotIncreaseScore
{
    M2GameManager *manager = [[M2GameManager alloc] init];
    // It doesn't matter what the scene is. It is not used in the test.
    M2Scene *scene = [M2Scene sceneWithSize:CGSizeMake(1, 1)];

    [manager startNewSessionWithScene:scene];

    // Invalidate the display link to prevent random tiles from being added.
    CADisplayLink *displayLink = [manager valueForKey:@"_addTileDisplayLink"];
    [displayLink invalidate];

    M2Grid *grid = [manager valueForKey:@"_grid"];

    // Add a single tile at (0, 0).
    // A tile at (0, 0) is at the top-left corner.
    [M2Tile insertNewTileToGrid:grid atPosition:M2PositionMake(0, 0)];

    // Move down. The tile should move.
    [manager moveToDirection:M2DirectionDown];

    NSInteger score = [[manager valueForKey:@"_score"] integerValue];

    XCTAssertEqual(score, 0, @"Score should not increase when a tile moves without merging");
}

@end
