Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538631;
	b=3m1jtf633l1sDJ2RC5mmv4KHgFy6ds+HA+xvCwgMWkZlSg4f1IedP4avPcjo+A2xohb/
	 93kCb5i+30DAYFdZ285ZbouImk4Bn3dUe2f/1e5c14wQSjU0ZEkkAClsJFHUtsQwhFWSK
	 BD5MnMYdcFaDr2TTIrY+7N7OAXpqfqMeDG54U9FYaJpWQ8PCjTNsisgPF5AFM5ETurx3i
	 O8p8K5UPhE0pUISkD6QOU1G/zL21KUsV9zOMZkW7y4+Mn7pbtDX60fOjHYDsMyCi4sPES
	 gaBHOZ4WUxc9EGPRUkWE0s/os8InWwbhOqkIKawN6oAFWh3gCjCRnIj8Pzm5eIKp4KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538631;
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
	bh=mZqSNA2T0KnNhDwFuz804tHEHLsmWpVp1DJriuXwdI0=;
	b=4P9duSDx7yaQuZG/m+tFbhSBjz0yhHVnd/f4bN3tpv/hYtUi98CmoQA+1WITYkCwXjwR
	 /g0tcRd8L38tes3j+521Out2EYJ0WNIzkWe9sDQbBcezt42sNoZmAzchXMf800FxluNKQ
	 8wR6WZx2j89oanjeVa+l9q25/ttMkbMa0JOiQp9qpI0dN8o9VWU5WY/P0kTCEAtdRUx5t
	 iFVnZv3jT0EycZKWpY8fy8lHevj2p9Ku95a1dTYsQ31j6KKE8xE5sj7d0nRpgFeQChfmx
	 K43mLU0lsmC01pr+8S6TvDTLJoC1P1GPJ22W/+zEp5Bw8VTJRfuFhpztEE1IBTJ4X1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jjqpmwo+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.56
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011056.outbound.protection.outlook.com [40.107.130.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF53606A33E;
	Thu, 17 Dec 2026 20:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF53606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jjqpmwo+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EeatnR7pVDHXhu2bGUQC62+FFCSttqjidbyDgLunYra1klz/RHdVgjesKy9jv5xlx0odggtxCiG4PjBJOIUesDEijMinjIW+rIMP25cgeCCcDk+MQ39MtNLS55q3uQFZRPGj9d5s8Pv84AxeGarOWm7WDdHQbhsCxN2wqFPFGlopbnIzXuA2S7thuc6JaoHWdagcNKPxsaGDg1ham7nLVZjKhjcVSdcz/O5sKqPRg/FO0q22YZCjFLQHq0ctJwVQWufksqJs7YiDZ+t8zeJbFUUUNwYw8ZSMYalPS8puQ7Q1ZZXkvyhGXc8lsOWBJUPPWnqwxpZdkNaJfS4OC4fgcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mZqSNA2T0KnNhDwFuz804tHEHLsmWpVp1DJriuXwdI0=;
 b=bxXrSejpn9lzgjZUrD37kaWK6TqpX5k9EZweIfBfJVccXC3C0SCFuVRZO8GIxMZ2Gu1thFKYt/9XdIE2dV7l8czfqmV4uStwXs8yS8c9aF+9XMjLJkhlPm1+uXQ6gbVF9vj61YzVUN7OCMVxkSCb7TPUI7rtWuvkZm4ODRPCI+g5YgsASUkyyRiQ/Bq3PY7pPf13nOW+jeJ8RI3wSQ+ZVvh65Cdfa+tS6Eod8RqXZuQQMe1omesxLgKqjczTksg39qNrtPv0kmiX2fIJ1Tg9pdntki4DTE61+Qe26MKgaL1hElYC6sr2DX0NuwMJvyqSeD3zepada/UbCjp29RlSZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mZqSNA2T0KnNhDwFuz804tHEHLsmWpVp1DJriuXwdI0=;
 b=Jjqpmwo+/iyaLV0ZgVxftM4wZzPK0pI0WXOl1NIWEY3o5KIW049OsNgcjnka8v2umi+sjeq8F/k4CvDnmUG6ldiy2aa9SJ+yg+bK6gbAInJFym0q+kmMrj1fdZVYlOt73Cdtbcqhz+sCGt5SVSPLJwMW6qaYn8cAG5OBCI6vftVNHYbG89vNNii/Id9UFOJYNXoNBR6EmYZ9+UW88Eae/2WL42e/aCrF8vOjFhZbplQdJBBYYGt3izgunxfyFTlabABo1GjYByFiuDHntxZghrwf2LU8Su+xGbHCs0xDnUuQK+UhpsOdjvhv/S+zivfUgTwgUVr5juTsmXp5UZdUFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA2PR04MB10259.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 20:17:00 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 20:17:00 +0000
From: Frank.Li@oss.nxp.com
Date: Thu, 17 Dec 2026 15:16:42 -0500
Subject: [PATCH 2/3] NTB: ntb_transport: use dmaengine_chan_dev() API
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-clean_dma_chan_dev-v1-2-9c8c428984a8@nxp.com>
References: <20261217-clean_dma_chan_dev-v1-0-9c8c428984a8@nxp.com>
In-Reply-To: <20261217-clean_dma_chan_dev-v1-0-9c8c428984a8@nxp.com>
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Jon Mason <jdmason@kudzu.us>, 
 Dave Jiang <dave.jiang@intel.com>, Allen Hubbe <allenbh@gmail.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797538604; l=1050;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=UyZTUlzBkimriGt9Eh2U+CMaNI2b1QGinYx4GR/Qosg=;
 b=5fLKIiYANOi9mCQ7OkEpgr8HF/5iEcNe9ljNt4j4CUm6kVx1w9pl0xVZRyxvtgk5qNAwfR3K3
 +VkclDUUfl/A8UR8m/CBSREGm/yfzUK/10mqRRtgIGRyTENxM09tjom
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH8P221CA0027.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA2PR04MB10259:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2e805734-f43c-4642-8c8e-a903a6964a7e
request-id: f8cd73ad-c36b-484a-da2e-08df5c7ab4f0
X-MS-Office365-Filtering-Correlation-Id: f8cd73ad-c36b-484a-da2e-08df5c7ab4f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|376014|7416014|11063799006|56012099006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|261026140227099003|261022075727099003|261026121527099003|261021130227099003|261022115727099003|261022105027099003|261026130827099003|261022113327099003|261021123027099003|261021121427099003|261021135927099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	V09gi/znYcgZM6H0ro/5lzPp4uONv7lsONcRaML2zH0ELKdzz0vWEx75Lqr19wf+LMoqBVA9mCDKU0lMDooWpU/Vifsa/RqCq6arbkjaIvZYHO7u6jXHJ075uHuYhMoKGgbSig5u393h1AT/eMBg722ygo9Metkw8t+w6n2jsDkQDwSQkZ19Bh/hLHoU6DH07GMLVWtJ7DjiR8h3fHLq8aAgBO0LQv+tWnKm9zx7NabXZLyLKZ3jJ4yhBvMMEyjvVcyXVP+3qz2RHKS2oJZOd/CTX+Ok5jgeQnrBQmCTEA0dJTv1+17CEzv2gm4we3rk5O4J6i39qSJRzNxABt7jEIzu5DmRqBVUzZ4yGmEn49L95kUINj9T+dmin6NjtkNk4Yq3PD2vBYpF+zmfepbyWSwK1Cp96qzY3awvSKIQuE9cVK4naLCym14AzZrqsB0jGenOXRGd8KgCJ8APpNse1EwGHtYLvctkQa0Z+bloYXT2gTLhmQYstfyOwCBd/KnU33LM6ntrl7yti6FDg21MLQXLCXMrT6HOvMB6bBeth+cBNZtJgY+SztMHBw1ZDRjoLIzj1GfqNFLsLrdBzRnST0pbSQpstmEKMVPfm7L6FTeOJLVxZ8FwKhmoZaJHgHJJvFbuc3/38rh+GFmD/cNuOI1BF9zrO8UY/xYwStfRmDU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(376014)(7416014)(11063799006)(56012099006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022075727099003)(261026121527099003)(261021130227099003)(261022115727099003)(261022105027099003)(261026130827099003)(261022113327099003)(261021123027099003)(261021121427099003)(261021135927099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZURxTDR3NGlLU3hxekhHY1k1TmtBSG0wNjdPSUZXZVd0YXJzeDlYZEFLOUxa?=
 =?utf-8?B?Rk9MenBaMlpneTdXT0YwTHNXaXRsWS95ckIvOUVEVEZnNjFVb1o4cnlBdUxO?=
 =?utf-8?B?eXpVSVYwSUJvcHAyTUQ1NUZUSkV1R0ZNQjE2M0V0UXhuM3lFRHhrUHc4NHRJ?=
 =?utf-8?B?dnBVbzJCb1R0V1NQU05jbzZ5L1NWRXJWMTVYT2laSkNJK0xYblJQdy8wYlZh?=
 =?utf-8?B?Z0Y5blY1Z0tsWGxXTkRka2RWaHpHMnFYUWtHNHZzd0wwNXUxc0tqbjl0MVpV?=
 =?utf-8?B?ZEc2K1RyVlFJUjBEZWNKSWNTK2pGZDZ6MXI2SXhuZ0JnU2c2RFRHTzMxdkFC?=
 =?utf-8?B?TmVVYklTMXp2djViaDNNd1NaMk1jVDU3WEtMN1lGcWs2dGpIemNZVmRpM1B3?=
 =?utf-8?B?TkJmWWtMeTZUcExWSzVmQUYxYURmanlJazdmRVU5SW12TnMyeEozbjV2L2lH?=
 =?utf-8?B?cUkxeEwwZUpCeExmMUR6eE5BT1dYZXN2N2pMcDRZZzJOTE9tZnB6YTNWWUdv?=
 =?utf-8?B?YVZlaUFLMEQ0cTIycWN3aHQrOHEwSS9DaEU4VE4xbE9ja05BWVlYbUxFUGYz?=
 =?utf-8?B?dWxZRzIyb0RBZEE4VXNjNnp2cXdpYnZ0TFJxejMwbzJ5b0ZIdU1KVU1mSDU5?=
 =?utf-8?B?cko4UzVLSlp2QkI2SlVqZ1BhMWNrRElrdGsyUDNoRkk4M0U1WENIL1FFcXM5?=
 =?utf-8?B?bEpOa1NVRlNBZExXRVEwV09uRlplcjlZZERMaitjREhHYjYzNnVtSFZZVEsz?=
 =?utf-8?B?T0txeVdLU0doTVNFcTNrMGg5U01BR3ptY3Bwb2FMUWQxS2M1VDZQRGlOVFI3?=
 =?utf-8?B?TWRZSVRaajdqelFFTXVXVEFXTmZxR2JWRGVYd1NkSitKOFUyN01pRUcwVmg5?=
 =?utf-8?B?OXBCMmQwOHcyaDFRS1VRV2U1U28xZWZ0WGZkZU5JNHNYdVA1M2d1dzhtYzU1?=
 =?utf-8?B?K0gxbXF2RXh1NkNSNjFUMkRRSzdDWUZiRXF0VGxTd3ZmN2VTazBsQ3piaHpk?=
 =?utf-8?B?SGk2OXNtb25BMkVrU29Ncjllc05CZDBkTk9YeCt5UmYvdGVzMHBWMFRyR2Z2?=
 =?utf-8?B?d08rK3dJMndJUjhlRm9GTG80Wkt5S3dxQ1U5SnJKNVV2YmhqaHFqQnFCT2J2?=
 =?utf-8?B?RXZhL3hsNjhPa3FoUUxxNjN3emUxM1VzVHlmMGE0eXA5UjVaWTAzd01zbXhB?=
 =?utf-8?B?WnJGSWJLTVJLZzVaR1R1VGR2SHZpYWJ3bkJaUk5CeC9ZOTQ4Z09RZTJVYXVK?=
 =?utf-8?B?Y1ZtZmw3MDRRMEJWdnNRK2JhRTc0M2ZERW9EMzYxQXRJbDBjRWs0SlQ1TnFM?=
 =?utf-8?B?M2R3Qkk5S1hrb1hnZU5iVUlGNWJQTysrc3pCcTFRTGhTQ09lR1JMVm5BTWNQ?=
 =?utf-8?B?L21JQlZXUTdrdUFHL3d3dFppTUk2cVFpRVhlL3ByV2pQNmlHU0EvQVNXQldH?=
 =?utf-8?B?cEdwWHZ2eFFWZkp0eWlRYkYvYTAyb1FvZWRhZ1Bwams2MCsxMUU0akVtVVdD?=
 =?utf-8?B?enZkVVBlVmpwTDMrdXZFVzk2UU1RQUhCT1AzZk9DRlpyNHY3T3RpU3BEd0Zz?=
 =?utf-8?B?SnNtUDBORTkveTNHOFJBaGc5V0xhWGkvWUw2dGdqcTJkenk4c2xwWUhhaGgv?=
 =?utf-8?B?cG5jVmUxdkd4ZEN1SmwrS2x2VlJOZW5VVDRkWGgrcUowaEJtTnEyRUljWFRz?=
 =?utf-8?B?Y0lkZjZFVnBObnkvMUFrZXpMTmFxS3JJTS9yTFBENXRqbFJqaHV4Q1pKc2U5?=
 =?utf-8?B?Tmw2cWpzWElKdzBJdU9DMDN6NmlIWStwVWVrQWM3YWtONGczOWxFUnNSVlE1?=
 =?utf-8?B?bUdDR3ZjUUVPK3hHTmdtVGZoUUl2VjJYMU1vMi9NY1c2SDVWalExcDV2YkhZ?=
 =?utf-8?B?QVlDK1ZGazJzUWNNWlBxWC9vQlpMSDZLOG5sSWFucFRrOHdOQ1Q2N0h6TSsx?=
 =?utf-8?B?aFllUEg5Slp3Z05aRUp4MnlpSHFyaUU5Y0pOUlZTd2lCdzlxS1Mxd1pRbTNu?=
 =?utf-8?B?WTE3Vk1KR0p4SDd2RDl6aXorb1RmZXFsVGg5RnNIZ2ZXclJjdkJBT0FHeDFI?=
 =?utf-8?B?U3hwVWR5akFLRlY2cFYxT1dUekdCbVR3YjdBTW9GZDdnMFRsV0FBRUhVZHYv?=
 =?utf-8?B?OGJma3dITmZ5VWZOaU5temRmd2taNHhjNEh1YjJyM3FIcFZmMWxsTDhoNk1i?=
 =?utf-8?B?MjRFclBNNVdDaThyVlRFc2Z2b0NyVWRYbCs0UGZaMVAzaXdYVFBXYVhIa1kw?=
 =?utf-8?B?cnhieGN1YVBFSHlxRGlneFVxTGJ1TTNxRCs0dGNKSVp0bG9PQkpkS01PaStn?=
 =?utf-8?B?U0pKWjlsUUV2SThpVVpNUUdBb3dYRmdFQ2krTU1EcjRmOGpiNnZNTi9HZkR4?=
 =?utf-8?Q?M3AqryeCL6IPm6vbkpGg0fQZJu60/mk8IYn+3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8cd73ad-c36b-484a-da2e-08df5c7ab4f0
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:17:00.2065
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9kzYli3Kb0rj+3IQppGzyHIHyNV3w+hn7OSQSurwPRTlNcwI0HBgoKhzi/zbK64LbvJ3D/Zh/E1K7vtDgvMVm0iA356GFmqVPZf9Jj//qDolgjuUba07BlPz5JS+5bD/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10259

From: Frank Li <Frank.Li@nxp.com>

Use dmaengine_chan_dev() to access DMA engine internal data structures
instead of dereferencing dma_chan::dev directly.

Since commit 6ad1b49cc30d ("dmaengine: add union chan_dev for
dma_chan::dev for clarity"), 'dev' is being renamed to 'chan_dev', but
code outside drivers/dma still uses 'dev'.

Convert ntb to use the helper APIs to prepare for removing 'dev' from
struct dma_chan.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/ntb/ntb_transport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index b336dfc96c1f5..43cc32ea45e1f 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -1999,7 +1999,7 @@ static void ntb_send_link_down(struct ntb_transport_qp *qp)
 
 static bool ntb_dma_filter_fn(struct dma_chan *chan, void *node)
 {
-	return dev_to_node(&chan->dev->device) == (int)(unsigned long)node;
+	return dev_to_node(dmaengine_chan_dev(chan)) == (int)(unsigned long)node;
 }
 
 /**

-- 
2.43.0

