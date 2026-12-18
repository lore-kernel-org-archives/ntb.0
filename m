Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609521;
	b=3/DbhxgZwfAsywGZuUkEbZLp4Sp1UI/yvfMSJ922dz/sKbUX6Fj2UVXzW+Wlunay+QPI
	 Rmr6gNiMWJMV0r5ahaB885ZN0iU1BE+6HwDeWR6wx8G6XwK00AE2fMzfV58Q+wbcgpNIa
	 dIIDkSoZKaG4hqMSUwLIstSGkuF/LYin55sUpDGeaUTszeosMh+AiggDZk2Z9zsYZ2Hy7
	 7eKIS3kRGAgq4STDsc5r2TQh264yRkwzx+Ylg0VqE7QMJsfe8nZgXc6OceEDvC+u5R6iu
	 2RaRbliDU5H75muZU1hRZB8/rghysCGK4ho/FtMGvSqACUUG2UWWHPTRomRKRDLmzcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609521;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=sb1txEVcosusnawPghrI7gGaA+3beT7CjJc57mwivNE=;
	b=y4k8TMgde3fPnYg+XQd8+Hb5w69ZEh5UA0UHTy8k7yqrQn8dA0FFYx+3WONc8+DJGgP5
	 TOu472wMZtWjR5W5qgOOE3fqWSX1tUEIqaM2rZ1gQmdJ5dBiBgcMHV8s3kuF2E5lcd96U
	 Vz7WwsM4KqVd4/2NjIVV3TaP61OQ3H+cqcG63iE2q1rcB56f+Q/4TJgK8IOz0IFuWOjE+
	 H0m+zsDIH+HCThPZwWipbX+85kVubD+11N6jqOjxhZKYKd2ZpwLMaKMbFILRrP5gyuky+
	 PjgYyM+oXEpUKEvdqvfUUiIuRh2G/bABzW6OS4XNhjnnYol5m33HWcW6IKZ1hI2WH/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GLyBNwOy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.9
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013009.outbound.protection.outlook.com [52.101.72.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0E4606A687;
	Fri, 18 Dec 2026 15:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0E4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GLyBNwOy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BdYZ0b06uCSq/qDq/XOptMDyUyGn/pbk/ADDW/vsm2YOb8m3x8KmmxFniDCUvLwJDHt/jsbLK0Fnccjlf30O7hwlODb4kNUNMqN3m9Hu0sLjntlOJF40oq57izu2JRXAczerU6DJxLM7h/eHmu0rkqWXVjkVPtTHWMSoUDajtT7rSZcfBjec6zra1+/szeffQQASgkXWB3gvH9Cq7nX/CctHxxOEEWITPeCnseOZsVU8kNXClV5wUuDuyz/Vx/eS3yV6NkekuRRlgJmDz/peU4Oz1xlTHRJzAmMhMds7eUQHEdVuEsFExQYq9IjiC9cLxzWYye9hNI0WhbTD+DXTMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sb1txEVcosusnawPghrI7gGaA+3beT7CjJc57mwivNE=;
 b=gouzmFbiJT+uYAd7Eenbmo0ZJY9/GjA9pgztH6IZyostL2wHiFUFNEsmKYyYUsB4HBn2cY1wRFZ2eRw3z4a2k81lGn2QSM6DxwbdPxboYz5dFpgHWlfiagdzjb1mSVTgL+x0XgSzRULE6V8MyRs2U1U2n1PXkMSHsLrKn2S8HgETtLVvmmUq2C0ZmmrL1jpnU38pDFLWs7pByxHMx/WFgi5qYZVu39nDOcRRZtrMwjinSQYL04Q/5SDAxpuyi//NkupVTw0BT+hpG1rLT/JuNjEY7bYkVcoQTpttyhaENsMWILQNM4idXExubeTwSB9EEGSrMXMZB9JQPq0A5zfqug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sb1txEVcosusnawPghrI7gGaA+3beT7CjJc57mwivNE=;
 b=GLyBNwOyaNy9Rd71bVphPx3oHQOXnNPzttIOEHy6SGofM+YBNRYpOaW01IYKCY2v4HuRJ7YyXjhVIM26pfDB5tQQw32ykLs+8ndvFmDb6xrCNn2fISeCEMXgK2/w4VrFYevFtoZztsrWWWWyySm+1ukxVM8TOGlHjQyYFFqezJ2kX+L6e3yfoUVgG8vf5GEHLz60XiAOIRDum80tuooFOYz0047DLaK6almxNhFW7Lcte5TC035SIdeHywhOZB3w2/ER4PK34oHRuB9CgWlVIe22bucwFDZ0aCkaEyTKBmQ8AOj3Ays3lG5lH38gvjCFvRtiNrVU04XpPRcG0FjjmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB9907.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 15:58:35 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:58:35 +0000
From: Frank.Li@oss.nxp.com
Date: Fri, 18 Dec 2026 10:58:20 -0500
Subject: [PATCH v2 1/4] rapidio: use dmaengine_chan_dev() and
 dma_chan_name() APIs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clean_dma_chan_dev-v2-1-a34e6cb3656e@nxp.com>
References: <20261218-clean_dma_chan_dev-v2-0-a34e6cb3656e@nxp.com>
In-Reply-To: <20261218-clean_dma_chan_dev-v2-0-a34e6cb3656e@nxp.com>
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Jon Mason <jdmason@kudzu.us>, 
 Dave Jiang <dave.jiang@intel.com>, Allen Hubbe <allenbh@gmail.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609505; l=10456;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=3aUvmbbu+KzMQQnaEw771TTerDE4pPvTX1CNZlYhaBs=;
 b=fvhSfp9SwWPAwojO7KtIQIIUDuzuEVhxvP50UERqe5hHN+tSt7Sk84H3d8tgRJLiHhpUAHXQQ
 xteQrh+oGu9CsP74YjXYf7Bs9dpQSmUsV6h/1wt7d39BHU0/Ws2/spN
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH7P220CA0025.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:326::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB9907:EE_
X-MS-PublicTrafficType: Email
client-request-id: e0dfa922-e223-4154-bc64-a5d61a60a59a
request-id: f94fc881-d086-4454-8f04-08df5d1fc60b
X-MS-Office365-Filtering-Correlation-Id: f94fc881-d086-4454-8f04-08df5d1fc60b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|7416014|1800799024|376014|56012099006|11063799006|6133799003|261021135927099003|22082099003|18002099003|261021130227099003|261022075727099003|261021123027099003|261022105027099003|261026140227099003|261021121427099003|261009223027099003|261022113327099003|261026130827099003|261028144727099003|261009221227099003|261026121527099003|261022115727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Gh+ZIJOTGVkusbyvaqDpTR58zdGnmDrldvjqaIPB9YrTlos5fvU5XYIlohUQCBUSeKol6wLB3PrTt256mWCBJNwamDLcwHGYfDOOhlTHQuHUeCIzoCrakKf5V2iu3pkTxyhiGIGzKVm2ViHYe1uLLtJev07FX71jVGdsN8NztaCZaj8OssoeMCOWyOA/poJtT+QZDsWm38/Y4pEAQAe4H7CpUwFC2iDLnPsXZpfqSIsHb7NZbr9UxtswEElAwvMOUmZW7guA2V5Uoqmb2VIXen4HHGc4CgsMRc3YFKd+k8NAAGrkk0iWHdodAKDz0oxbJDHi0UYxH5KJURX0jc3Xb/ypkIcZnazzbt6RIqvZwsctu1bY1r68Rh/aEaJRA3gt4B1kYqyWdYycKW2d+pLiWkNN+/542LM9gof8DsvbRuh/EAriy8l6Po3S/kSTW87waS7yFHVZ1QEJVHzx87MLzz/vOijDxOfnTVsZbBOJMAJj915q0EU6hERTej0RoRVfHHVNVGiSZOFqHFEW9SourDvaW/YbCK6oSegaCzLYl/UbhCNcPc9E+51dF8XpHpz56s6gHInjjfsDyAa/4N4TYRkf1fmYZ/Oerv+KUkM/98aEsi2p2qiwW4RzeSDrPYtDDUjGU6o35lTKSMXYYusNVItiwoGvtBoGTMagx7rHYsc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(7416014)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(261021135927099003)(22082099003)(18002099003)(261021130227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261022113327099003)(261026130827099003)(261028144727099003)(261009221227099003)(261026121527099003)(261022115727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UXdmQXdKM2JldUJHUW9kTEtPUkZUSzhGV1JZQjVLNDFCV1RWK0FldzdLb3lx?=
 =?utf-8?B?WVd2Q1NhS3laN2NnT3FZTDlWcTRJT2pwKytFUk9Sa0RLQk5iVlZKUnA2bkM1?=
 =?utf-8?B?SWRQT21adG81aDQzbVpqUk9zenU5bXFRMytLNWI3U09nVDN3UTRGczdodi9i?=
 =?utf-8?B?R3FCZlRLR3lybFRjR2VFQ0EwaFhLNlNSME1jSTlEbUppaTViYm5GRzBtMTB0?=
 =?utf-8?B?L2JBWTIzSlVzVFNqTzVyRG5BWmszMUdyeDhCZ1hab1pzUlcvbjRrUHU1T1A2?=
 =?utf-8?B?dGNVYU8weUFaMW1URHNJVnFqYVQ4TVg2OHBrU0ZJeE1SODRkS0dYVGM5Wlgz?=
 =?utf-8?B?NVFya0VyaDZzSElRZEV0WW9hWmVWTHRvT1QxeHhFWHVXQ2w4NjNUcFNsOXA0?=
 =?utf-8?B?MGF4TFVtMFlnMzkwS0QxQ1owTVNDNDlZT1V2Skc1NXJPdUhqRWxtUmVNV3Bt?=
 =?utf-8?B?czlmYlNOendsdnJhT1JnTmpaMEJrdDZYU0ZxRlZMZWFzT0NsdzJtSGd5dkpF?=
 =?utf-8?B?cWNkVXJ3bGkwaTl4NGhMeFNDdUFNcHNyQUtSV216dzZpSVZTb2lZMXAyUEpU?=
 =?utf-8?B?Q0dFTGpxSDBJcEpvaTg0VjVOSGdSQzlDTGYreTA5YVcwcWxoZWFPSjFDcFhS?=
 =?utf-8?B?ckM4VXBXZ3h1SDNCYlltcjlHaHp6V1JBOW0wazNCK3R2bmtIQ3J1OXNObGdz?=
 =?utf-8?B?NmN3SFRONUJZL0YycGJ6MWpyMlFSOXdwZ05oS2JOS3ZDTTlUcXpJU3hFNEla?=
 =?utf-8?B?ZGV0YTgxRys3ajI4U1F6UStTYVdwdFZhL2t6R1J4dVFYd21MUjkwWFlBSFVj?=
 =?utf-8?B?dGZKWHN2d3gyY3F1OXAyWDZRNzlhTlZNdWtxZGhmNUhIaWxUcHVBWEFzRUt6?=
 =?utf-8?B?WTBMTFc4VmZDQWdlZGFiRTM5M1pmVk9pUitCYzc5VWIwcTRtUER0VElneVdo?=
 =?utf-8?B?eUVJa2RBQlloWjBhaVVwVUQyK09QV2s3akw5SkhuMFN0Ymx3VllqRS9jZHkw?=
 =?utf-8?B?RnRsc0JHay9HZVlERVg3bzljNE50QVlESDgrZlZPMk5pNUVZUlUwM2EyWFVl?=
 =?utf-8?B?Q3dtcHdKbUpYWjBvL2NVN3BNcy9GR0VXa1ArcmxYYTB5YkdaWTROR1lwOFJi?=
 =?utf-8?B?Ym5BeXhiaTRPUnQ5Y0VBdDFuWE5jd3pjclozRE5DUUZwbVB5eUlmQVhaY2s3?=
 =?utf-8?B?VGRwOUxISUoyb3BBOXJsNWFaTDZDUDZwc3RCUHdKYXFzZ1RSN2JrSUc5bmZ4?=
 =?utf-8?B?azI4dlE1bHZORjltNUt1bXZvRWpRaHdBUHpBUlZobXZxNW9IMWhLaWlGQUZQ?=
 =?utf-8?B?empTck4xUmtPUWZmVzIwaXpWUjlKMEFVTTFrWit2V0NMa1JNbWE2Q2FuWTlB?=
 =?utf-8?B?MEsyejB4Tm02TWhFNXoxQXBVS3c4Yis3SXdkZnY0NFVTTFoyU3h3T3dib0k2?=
 =?utf-8?B?dHl4QXlabGtXVnh1b1JMemZSd21ucjFocE03QVd6Zlk4TjlpS0hpVTUxWnZt?=
 =?utf-8?B?ZE1jMGYrMFVmdk1TSFE2eEFiSzJ0T1lQMmNYS1hVbFUwajNQRE5QbGhESXc1?=
 =?utf-8?B?MmZwWUxTWU9uV2cxUkZKSTYrOWh1ZGltSHZFbVYyZHJURHJvaEthQTJmZ3Ri?=
 =?utf-8?B?dFNCNkJWY0dKRmhLWkRUdk1HVTQ1akJNLzF4UEZ2MmNEWXVQamVHL3BvdVJw?=
 =?utf-8?B?c1h2Q2hVNDhXOGMvT3BPOElBYnAxYm1zZ05qSVlCeFZWUllrWUIybDY2M0NK?=
 =?utf-8?B?Nkw0MXUrTEYrdlZJMDVseXo2N1Q2b3lLTWhaUTVIY0g2SWFMT1BhL1FNZkRh?=
 =?utf-8?B?RGhRVEY0ZGo2R0xRSEVScVkxMWJPeDlqbzdWcUdTZjBkcng4UHJOYU8vYk02?=
 =?utf-8?B?ZW5lZzFoaklVQzlxRisxMWkwTG5abHVnZ2RlSnJwZUdHb1VOa1JLL0tBakwv?=
 =?utf-8?B?VFk3SGg4ZGQvbXA5WG00TFUzMm4zQlNJUi9lZ3p4ZCtjY0piRmtzNndrb0tL?=
 =?utf-8?B?S21sZVltdnBOV2EzY2Y1cU40VU1JZi91eUtEdlVvU0NVcVVKZ0pFczZ4ZWQx?=
 =?utf-8?B?eW1aU2J3bXpRcmdrakRqci9LU1JVZVp2ZDNlTTkzQkpKbUVJaEFLU1RreUF5?=
 =?utf-8?B?WHY3U2Rvd2RBaTBzelgrdmg0QzZYRFdudnJzdUhTZkhYNW14UWtUa1ArRmJC?=
 =?utf-8?B?dys2OXF1TDc5MytLQU1Yb0ZRU1pYaElXSHZtOStzM1pwYnBoSzVubm0zQmxz?=
 =?utf-8?B?RmxQa1NSNk9MTzlZUkkwN3NKbDNRSHZwMW51bXFva1VTT2tlTU04MFRtNmZI?=
 =?utf-8?B?Z0t4bkRWV1Z2TU1nNHgxUndvcE1EbFBzTHdScFlHamtUYWtHS2tHbXVpUHlL?=
 =?utf-8?Q?h7NTC95z2OIq8y3THSbKkZCdhszkTlBWjP0lV?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f94fc881-d086-4454-8f04-08df5d1fc60b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:58:35.8534
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JfJkhAiDYFYSNpxm5NhFtZ1F8E7RlTFBkO6QAqoR5uLN16n6TBQSHjM3rU2GysqBicqpyiTGkPzMjUyzgYBwnLvpbiZLTQBy1ePYU+ZkgEWerDrgMqzPmzX/q/RRaQuI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB9907

From: Frank Li <Frank.Li@nxp.com>

Use dmaengine_chan_dev() and dma_chan_name() to access DMA engine
internal data structures instead of dereferencing dma_chan::dev directly.

Since commit 6ad1b49cc30d ("dmaengine: add union chan_dev for
dma_chan::dev for clarity"), 'dev' is being renamed to 'chan_dev', but
code outside drivers/dma still uses 'dev'.

Convert rapidio to use the helper APIs to prepare for removing 'dev'
from struct dma_chan.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/rapidio/devices/rio_mport_cdev.c |  2 +-
 drivers/rapidio/devices/tsi721_dma.c     | 60 ++++++++++++++++----------------
 2 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio/devices/rio_mport_cdev.c
index 9a7eec12a259d..b7d4952351c6c 100644
--- a/drivers/rapidio/devices/rio_mport_cdev.c
+++ b/drivers/rapidio/devices/rio_mport_cdev.c
@@ -696,7 +696,7 @@ static int do_dma_request(struct mport_dma_req *req,
 
 	rmcd_debug(DMA, "%s(%d) uses %s for DMA_%s",
 		   current->comm, task_pid_nr(current),
-		   dev_name(&chan->dev->device),
+		   dma_chan_name(chan),
 		   (dir == DMA_DEV_TO_MEM)?"READ":"WRITE");
 
 	/* Initialize DMA transaction request */
diff --git a/drivers/rapidio/devices/tsi721_dma.c b/drivers/rapidio/devices/tsi721_dma.c
index 52749f1d2a11a..5457ba07cf4c4 100644
--- a/drivers/rapidio/devices/tsi721_dma.c
+++ b/drivers/rapidio/devices/tsi721_dma.c
@@ -72,7 +72,7 @@ static int tsi721_bdma_ch_init(struct tsi721_bdma_chan *bdma_chan, int bd_num)
 	struct tsi721_device *priv = to_tsi721(bdma_chan->dchan.device);
 #endif
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan), "DMAC%d", bdma_chan->id);
 
 	/*
 	 * Allocate space for DMA descriptors
@@ -88,7 +88,7 @@ static int tsi721_bdma_ch_init(struct tsi721_bdma_chan *bdma_chan, int bd_num)
 	bdma_chan->bd_phys = bd_phys;
 	bdma_chan->bd_base = bd_ptr;
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device,
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan),
 		  "DMAC%d descriptors @ %p (phys = %pad)",
 		  bdma_chan->id, bd_ptr, &bd_phys);
 
@@ -112,9 +112,9 @@ static int tsi721_bdma_ch_init(struct tsi721_bdma_chan *bdma_chan, int bd_num)
 	bdma_chan->sts_base = sts_ptr;
 	bdma_chan->sts_size = sts_size;
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device,
-		"DMAC%d desc status FIFO @ %p (phys = %pad) size=0x%x",
-		bdma_chan->id, sts_ptr, &sts_phys, sts_size);
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan),
+		  "DMAC%d desc status FIFO @ %p (phys = %pad) size=0x%x",
+		  bdma_chan->id, sts_ptr, &sts_phys, sts_size);
 
 	/* Initialize DMA descriptors ring using added link descriptor */
 	bd_ptr[bd_num].type_id = cpu_to_le32(DTYPE3 << 29);
@@ -153,7 +153,7 @@ static int tsi721_bdma_ch_init(struct tsi721_bdma_chan *bdma_chan, int bd_num)
 				 priv->msix[idx].irq_name, (void *)bdma_chan);
 
 		if (rc) {
-			tsi_debug(DMA, &bdma_chan->dchan.dev->device,
+			tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan),
 				  "Unable to get MSI-X for DMAC%d-DONE",
 				  bdma_chan->id);
 			goto err_out;
@@ -165,7 +165,7 @@ static int tsi721_bdma_ch_init(struct tsi721_bdma_chan *bdma_chan, int bd_num)
 				priv->msix[idx].irq_name, (void *)bdma_chan);
 
 		if (rc)	{
-			tsi_debug(DMA, &bdma_chan->dchan.dev->device,
+			tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan),
 				  "Unable to get MSI-X for DMAC%d-INT",
 				  bdma_chan->id);
 			free_irq(
@@ -305,20 +305,20 @@ static irqreturn_t tsi721_bdma_msix(int irq, void *ptr)
 static void tsi721_start_dma(struct tsi721_bdma_chan *bdma_chan)
 {
 	if (!tsi721_dma_is_idle(bdma_chan)) {
-		tsi_err(&bdma_chan->dchan.dev->device,
+		tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 			"DMAC%d Attempt to start non-idle channel",
 			bdma_chan->id);
 		return;
 	}
 
 	if (bdma_chan->wr_count == bdma_chan->wr_count_next) {
-		tsi_err(&bdma_chan->dchan.dev->device,
+		tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 			"DMAC%d Attempt to start DMA with no BDs ready %d",
 			bdma_chan->id, task_pid_nr(current));
 		return;
 	}
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device, "DMAC%d (wrc=%d) %d",
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan), "DMAC%d (wrc=%d) %d",
 		  bdma_chan->id, bdma_chan->wr_count_next,
 		  task_pid_nr(current));
 
@@ -422,7 +422,7 @@ static int tsi721_submit_sg(struct tsi721_tx_desc *desc)
 	struct tsi721_dma_desc *bd_ptr = NULL;
 	u32 idx, rd_idx;
 	u32 add_count = 0;
-	struct device *ch_dev = &dchan->dev->device;
+	struct device *ch_dev = dmaengine_chan_dev(dchan);
 
 	if (!tsi721_dma_is_idle(bdma_chan)) {
 		tsi_err(ch_dev, "DMAC%d ERR: Attempt to use non-idle channel",
@@ -536,7 +536,7 @@ static void tsi721_advance_work(struct tsi721_bdma_chan *bdma_chan,
 {
 	int err;
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan), "DMAC%d", bdma_chan->id);
 
 	if (!tsi721_dma_is_idle(bdma_chan))
 		return;
@@ -558,13 +558,13 @@ static void tsi721_advance_work(struct tsi721_bdma_chan *bdma_chan,
 			tsi721_start_dma(bdma_chan);
 		else {
 			tsi721_dma_tx_err(bdma_chan, desc);
-			tsi_debug(DMA, &bdma_chan->dchan.dev->device,
-				"DMAC%d ERR: tsi721_submit_sg failed with err=%d",
-				bdma_chan->id, err);
+			tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan),
+				  "DMAC%d ERR: tsi721_submit_sg failed with err=%d",
+				  bdma_chan->id, err);
 		}
 	}
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device, "DMAC%d Exit",
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan), "DMAC%d Exit",
 		  bdma_chan->id);
 }
 
@@ -574,7 +574,7 @@ static void tsi721_dma_tasklet(unsigned long data)
 	u32 dmac_int, dmac_sts;
 
 	dmac_int = ioread32(bdma_chan->regs + TSI721_DMAC_INT);
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device, "DMAC%d_INT = 0x%x",
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan), "DMAC%d_INT = 0x%x",
 		  bdma_chan->id, dmac_int);
 	/* Clear channel interrupts */
 	iowrite32(dmac_int, bdma_chan->regs + TSI721_DMAC_INT);
@@ -585,7 +585,7 @@ static void tsi721_dma_tasklet(unsigned long data)
 
 		desc = bdma_chan->active_tx;
 		dmac_sts = ioread32(bdma_chan->regs + TSI721_DMAC_STS);
-		tsi_err(&bdma_chan->dchan.dev->device,
+		tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 			"DMAC%d_STS = 0x%x did=%d raddr=0x%llx",
 			bdma_chan->id, dmac_sts, desc->destid, desc->rio_addr);
 
@@ -608,7 +608,7 @@ static void tsi721_dma_tasklet(unsigned long data)
 		} while ((dmac_sts & TSI721_DMAC_STS_ABORT) && i);
 
 		if (dmac_sts & TSI721_DMAC_STS_ABORT) {
-			tsi_err(&bdma_chan->dchan.dev->device,
+			tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 				"Failed to re-initiate DMAC%d",	bdma_chan->id);
 			spin_unlock(&bdma_chan->lock);
 			goto err_out;
@@ -649,7 +649,7 @@ static void tsi721_dma_tasklet(unsigned long data)
 	}
 
 	if (dmac_int & TSI721_DMAC_INT_STFULL) {
-		tsi_err(&bdma_chan->dchan.dev->device,
+		tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 			"DMAC%d descriptor status FIFO is full",
 			bdma_chan->id);
 	}
@@ -698,7 +698,7 @@ static dma_cookie_t tsi721_tx_submit(struct dma_async_tx_descriptor *txd)
 
 	/* Check if the descriptor is detached from any lists */
 	if (!list_empty(&desc->desc_node)) {
-		tsi_err(&bdma_chan->dchan.dev->device,
+		tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 			"DMAC%d wrong state of descriptor %p",
 			bdma_chan->id, txd);
 		return -EIO;
@@ -726,14 +726,14 @@ static int tsi721_alloc_chan_resources(struct dma_chan *dchan)
 	struct tsi721_tx_desc *desc;
 	int i;
 
-	tsi_debug(DMA, &dchan->dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(dchan), "DMAC%d", bdma_chan->id);
 
 	if (bdma_chan->bd_base)
 		return dma_txqueue_sz;
 
 	/* Initialize BDMA channel */
 	if (tsi721_bdma_ch_init(bdma_chan, dma_desc_per_channel)) {
-		tsi_err(&dchan->dev->device, "Unable to initialize DMAC%d",
+		tsi_err(dmaengine_chan_dev(dchan), "Unable to initialize DMAC%d",
 			bdma_chan->id);
 		return -ENODEV;
 	}
@@ -781,7 +781,7 @@ static void tsi721_free_chan_resources(struct dma_chan *dchan)
 {
 	struct tsi721_bdma_chan *bdma_chan = to_tsi721_chan(dchan);
 
-	tsi_debug(DMA, &dchan->dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(dchan), "DMAC%d", bdma_chan->id);
 
 	if (!bdma_chan->bd_base)
 		return;
@@ -812,7 +812,7 @@ static void tsi721_issue_pending(struct dma_chan *dchan)
 {
 	struct tsi721_bdma_chan *bdma_chan = to_tsi721_chan(dchan);
 
-	tsi_debug(DMA, &dchan->dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(dchan), "DMAC%d", bdma_chan->id);
 
 	spin_lock_bh(&bdma_chan->lock);
 	if (tsi721_dma_is_idle(bdma_chan) && bdma_chan->active) {
@@ -834,12 +834,12 @@ struct dma_async_tx_descriptor *tsi721_prep_rio_sg(struct dma_chan *dchan,
 	struct dma_async_tx_descriptor *txd = NULL;
 
 	if (!sgl || !sg_len) {
-		tsi_err(&dchan->dev->device, "DMAC%d No SG list",
+		tsi_err(dmaengine_chan_dev(dchan), "DMAC%d No SG list",
 			bdma_chan->id);
 		return ERR_PTR(-EINVAL);
 	}
 
-	tsi_debug(DMA, &dchan->dev->device, "DMAC%d %s", bdma_chan->id,
+	tsi_debug(DMA, dmaengine_chan_dev(dchan), "DMAC%d %s", bdma_chan->id,
 		  (dir == DMA_DEV_TO_MEM)?"READ":"WRITE");
 
 	if (dir == DMA_DEV_TO_MEM)
@@ -858,7 +858,7 @@ struct dma_async_tx_descriptor *tsi721_prep_rio_sg(struct dma_chan *dchan,
 			break;
 		}
 	} else {
-		tsi_err(&dchan->dev->device,
+		tsi_err(dmaengine_chan_dev(dchan),
 			"DMAC%d Unsupported DMA direction option",
 			bdma_chan->id);
 		return ERR_PTR(-EINVAL);
@@ -883,7 +883,7 @@ struct dma_async_tx_descriptor *tsi721_prep_rio_sg(struct dma_chan *dchan,
 	spin_unlock_bh(&bdma_chan->lock);
 
 	if (!txd) {
-		tsi_debug(DMA, &dchan->dev->device,
+		tsi_debug(DMA, dmaengine_chan_dev(dchan),
 			  "DMAC%d free TXD is not available", bdma_chan->id);
 		return ERR_PTR(-EBUSY);
 	}
@@ -897,7 +897,7 @@ static int tsi721_terminate_all(struct dma_chan *dchan)
 	struct tsi721_tx_desc *desc, *_d;
 	LIST_HEAD(list);
 
-	tsi_debug(DMA, &dchan->dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(dchan), "DMAC%d", bdma_chan->id);
 
 	spin_lock_bh(&bdma_chan->lock);
 

-- 
2.43.0

