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

@interface M2GameManager ()
- (void)startNewSessionWithScene:(M2Scene *)scene;
- (void)moveToDirection:(M2Direction)direction;
@end

@interface M2Grid ()
- (void)insertTile:(M2Tile *)tile atPosition:(M2Position)position;
@end

@interface m2048Tests : XCTestCase

@end

@implementation m2048Tests

- (void)setUp
{
    [super setUp];
    // Put setup code here. This method is called before the invocation of each test method in the class.
}

- (void)tearDown
{
    // Put teardown code here. This method is called after the invocation of each test method in the class.
    [super tearDown];
}

- (void)testScoreAfterMovingWithoutMerging
{
    M2GameManager *manager = [[M2GameManager alloc] init];
    M2Scene *scene = [[M2Scene alloc] init];
    [manager startNewSessionWithScene:scene];

    M2Grid *grid = [manager valueForKey:@"grid"];
    [grid removeAllTilesAnimated:NO];

    M2Tile *tile = [M2Tile insertNewTileToCell:[grid cellAtPosition:M2PositionMake(0, 0)]];
    tile.level = 1;

    [manager setValue:@(0) forKey:@"score"];

    [manager moveToDirection:M2DirectionRight];

    NSInteger score = [[manager valueForKey:@"score"] integerValue];
    XCTAssertEqual(score, 0, @"Score should not increase when a tile moves without merging.");
}

@end
