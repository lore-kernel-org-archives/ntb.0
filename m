Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217739;
	b=B72bzuu7RdueAECpk3mA1L2wfDCYnCjc8kf0F+zn87KpHgJ7IgSe1MBJallDW2CHPgxu
	 d4hq7aUl0kOExQhiav8w6VLdGtprn4q+Rto7K9iqTaX028KcSlSTbQiDAn2kW1w60Ys6n
	 aAzQKwe8TwbhUXFI7wFrTE08o/tSAIJsqJ5QQs5OH7Mp8/+tSegrGlLWKMLZY/f34mpvn
	 bu3xxlILBQlN9qo7KfeTXF0dwWLGWq0/3F4Kq8IJwsmUKIWj8qHPCxFNnLZYcJzdBwHi8
	 RhyYjKgv9bY27G91EbCh91VhQxUNJd4yTOG5LZmaC0PDE7PIAEn5Ud38Ba0uUjcztXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217739;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vIQ8DB5rYH9rpQHT7E7xxUtE9Q9LBoFMaiY+C3mD4EU=;
	b=KzjQj2+FpYbeYXUrl4WvYYXBlvItrqfJiNmpouFWucurMXAtcXp6WjscPpAABbjb2E+E
	 4bl06Xz3fzwEhDOmiWj9T6wdEcoYWepnto9c9a8UdlvhCTbir4pfQC1aqjEnSq2skuUoF
	 a2fPB1DBWZNsd2D0evCMf37xcLvzFr6bZmcZubj+uJ+J+yEpHcpMnX8wW8vZ8fL4drQYm
	 17nY55rfHKzaXBIHdgbBMG7yBh1hz6liiMjn8Sh/zxQrNtSAqIYFUwwG59P8c0DcLv9Lc
	 Lb/SBi5ASZZQFR8Sik6FnQ6HkpiLT5DWK1X83vOlWqtE5F9AQFgBJkau21fPXpnQbHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=qyNmJqkg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.137
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11020137.outbound.protection.outlook.com [52.101.229.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0093E606A331;
	Wed,  2 Dec 2026 13:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0093E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=qyNmJqkg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nsRSDslravbhU9Y4WY6QYdSb2x6Tz9Q2Z88O6yLulqRGNjmwHKhK8HkDEvFQT0kbCg8Yjl7fFM0AWlwXYvsINQ1o+8RktXIa2G6zkXOCGIrdNy6ZlhZK0+vW+twPrnhYMBoRAf80rnhNuggD5w2LenJHdLGSAIaHiI9Ji5uo98wOxMTTk7uKK0CVYbLtFIyKG1FnhEQ03cccMYRrq2Nmkm4XKe/Uhni94B2AXanMf0QsILFVeJ/PnBhLDWv3xLz5uGaGri3+nYKUPH1pznhzX5fCIS9Kh61/tafraDWupFBBIdLKtopNtWgYX/KmcZyUBC92qgrsy8VNmUPx65gPgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vIQ8DB5rYH9rpQHT7E7xxUtE9Q9LBoFMaiY+C3mD4EU=;
 b=iaa5bKcS/P4O80FIYKmYaGBtA3tbNQC5dG77O5aIzZ2aJQ6BeQdwvQomWjaCHygJgYI51Bqk7jemPabfUYTJ7yOrE/1ogxLUjgMXC+UO2aMOrNgeHKjc/XoXSbSFN66/osskoDDi0vMKhnBU3grptqokJ9SW3Dy0cZzrMeCivSEw5W9L/RFs6+Ph3qnozd8qgsEef7bXJtm31PzwIDi0UyVpWmDczJ4TXWDi3SK4BPTP4D1wb3RsaipFwA6G6A+eRdHGrgACs/f28iz0fH8Kk8On7GdPnmua6PxBIeE9Hymn8m3fVcr/gSz+JcOsSzY5aZC/g1RFm+07Qv/7wHP35A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vIQ8DB5rYH9rpQHT7E7xxUtE9Q9LBoFMaiY+C3mD4EU=;
 b=qyNmJqkgSiktFfL7woUh7O3qImOnebGS9DuPU9Te7nvmEkcoGR4w5V465XYY4EVZtItqoboO5OmwUwgQCrVphn1lIZC5PeWkDrUKxqxENzQKWvWEof0noj2xR4V0g2Feg3IQxG6uaU9gG4dD4fUJnZs2mUHp4L55kz8FrTRXDJg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by OS9P286MB7936.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:475::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:22:15 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 13:22:15 +0000
Date: Wed, 2 Dec 2026 22:22:13 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Cc: Jon Mason <jdmason@kudzu.us>, Dave Jiang <dave.jiang@intel.com>, 
	Allen Hubbe <allenbh@gmail.com>, ntb@lists.linux.dev, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org, yangqixiao <yangqixiao@inspur.com>
Subject: Re: [PATCH v3] ntb: ntb_tool: accept hexadecimal addresses in
 peer_mw_trans again
Message-ID: <aw-40D6odCTrr9ev@z790sl>
References: <20261201161658.6286-1-kaynak.oguzhan0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201161658.6286-1-kaynak.oguzhan0@gmail.com>
X-ClientProxiedBy: TYCPR01CA0207.jpnprd01.prod.outlook.com
 (2603:1096:405:7a::8) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|OS9P286MB7936:EE_
X-MS-Office365-Filtering-Correlation-Id: c7b4ff6e-473d-4a74-2571-08df5077482d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|366016|23010399003|1800799024|5023799004|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	0vDSrYRQle8gavCubXc62PpOzowzzOvxNno9ggGK/771s4le4WisLCF5oXzQYByjshdT97WkmjMJx4ma5EknWPpxAGyitpCeXhF1H+H4JxVwl+AQi8MQFIT9swwU1W076AysYQS22J6Q5JxtSOsnf/CPcGalYl1VpqdFBtgWA2PTGZRXPdIU+hNlnEFzMU5FnKOtQaBYZJw8UAqQpbycLwzqBRFU99B4EN7q0HS8M1abKXjho9ZyLqdbxHYvETSO2e12WhnymRaq0XIzoYaJzIRoynvku6JguqF9mbB8KfBlGp3Cz3XXHKtv0PmGEnqNefq8lan9ttQwRGviquFEYHu5kedevEvO4ggxEk8WfuibHXARzNdLOsVy1WEDl4TJUNojuY0DhC0CcZ/fnGM6RBG0ojpu5d1iO/Hpn7pVUJnzOJUipGWNM27YnHqTVat7rGT5LA2UBKg3QH7pvIfk5d3RkAtk2YXaqMH8MUtUI3k1GoePcIHkWGnY7VFqQKTTsObSqpuI95a2ShiKjBHk0AFzYMhr/t5WyE7aYddLBURhH3VK4KDrOTHZ4E/LHNqqdK0Q1cFPDKIoJ4dRcqBDL/qKTFxvQn+1mZ6SSdEdg1QDZoaElNtFPHDHPY4rDFEV
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(5023799004)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LtEcryJMQPB0hu9rL8iCRSRF6GMvk2Rx6tGA6NxsD7Vi3RLkcEJNq6nbpjAj?=
 =?us-ascii?Q?z9jIIC2TgGc6fBU/4vVutXhLMXtzlL+D1zyKz/6lBmthwfpSXS0yuer8FLmA?=
 =?us-ascii?Q?Db5T2R6dzFP828M0srLJeN0PN0ZwnP99teDFpcNVFJqInIwRV/plqf11tiwt?=
 =?us-ascii?Q?UK5VQ3zWrVIsSaOvqiFqTg2bVriM+6qCl9C3Cqmgqu4oyJkeanXBrWrY5q99?=
 =?us-ascii?Q?bzSXRoGy8dHQp67niC22D4p+YM/T39PUuEi4tQ1h6nWDJpktQbw9ZCSo0/+y?=
 =?us-ascii?Q?WXaYgIkeCqgyZGBvbbtZ12fOeqedeW6q7V7rSjToAX0MDgAX1RE22WbkORpW?=
 =?us-ascii?Q?wUh1FFgPsw82d0qwEyq8/ISl4S4cR5N5VObz5tzsLU5s7zD+NXr+TZ1TzT8N?=
 =?us-ascii?Q?OMxBtY2ceRqAXrVEq8dCXNHySix+tMJZUpU6XMicNBhIgftUSS1DBQtY5/Oa?=
 =?us-ascii?Q?k0V0RG8BedJyFiHB9eswPGDojfimCe6+Z5FXd+nvk7/R7Qd6eEvlX2nCYJ36?=
 =?us-ascii?Q?+MjqMfgPnjsJQopSOGVFLPfvY7lEOvJ3cLVIfdWZClPYaYCcaYeOcxMphYUJ?=
 =?us-ascii?Q?kbUBgfsBGprlFglKG0L/ayZ6LCaSq9EbTlvqCVYqdIjHF/2QWkxGwQQsEkfD?=
 =?us-ascii?Q?lqX8Y561nmUjGx0HR49utjaMusvczFC5Sj010HtifVvqG3dALC/kROQGynJF?=
 =?us-ascii?Q?pDGy+qUu2MEtlpCrreLdNUcuL7Cu/x75kq5+kX9hheahhnF8ruM4FRSo+w8k?=
 =?us-ascii?Q?Y5ehiP7ZDF6t1JxZwfSNxyMy2svBSsDIkjqF5weC+to5dMMkCtKAzDJjM4yQ?=
 =?us-ascii?Q?9UwHvPsOfkiXJuvP3nUIsbLHWG1836ldDVlHKfrutpa5U9ndhqPaeT/Vvlpk?=
 =?us-ascii?Q?gVVhJML9Roy54ByOirw+vQn/fJAiw3PqWuziYI5pUQG8E0Pcs76ugY56M/+w?=
 =?us-ascii?Q?i1Zx83Q5mGlVAFimx4V+QaGWqoS5xHExx8xUK8t6FVKGbHIp7dc3NRVkHw7l?=
 =?us-ascii?Q?JtPoz3jf87MDhj8hO3zHUPcFFSdN2+cUOLQMNHCSvduEOzdUGnQhVSU9BnbO?=
 =?us-ascii?Q?DTf604pdf6ISA6wrDSLAX8dYI0NwfJtJNpXXAu8Tyx0KRL8K3mWKEnePBHVG?=
 =?us-ascii?Q?n5kJGfZGxZaTEyABopNK55zmcpKcgyPUsbuAcZZfrcaxDbohbhUSeJRaL2nM?=
 =?us-ascii?Q?aCnJv7cA5K9IPMZmFEtMjJjf64pMScoozGIi08AVvfSk9Qd/OTjkJGfYu4ol?=
 =?us-ascii?Q?bCVwGXBeFLmCuO41F9AD4JJhaUB93cOTEyulnjPsuFnKBdV/xE5LVhaWrBxs?=
 =?us-ascii?Q?SJoQlCJ9IYSRMoD1SSwJLm/j31uSZ6mANLJ30kdwcCRr8eZNBtU3IGW7x5tP?=
 =?us-ascii?Q?UWtDb2IY2BQ5Rf56h83IeX67IrmG27Ewq/DxISeXVMXDwaJenwKJbI3rkYzc?=
 =?us-ascii?Q?RpLCCkza09/c8Zc0L/oa0F4CHQd/Arl6CnZxX7UmKBaN8PRlyfs+Lv5NoAmB?=
 =?us-ascii?Q?VzDHzmnKGq1HAZfbvI2xSjJD/+DudtSePgdlXVhWq3ciajDAjgjSRx7oipk5?=
 =?us-ascii?Q?yDpjG+9hvc/TiVkuYRZ/mY/L22zTrQ9+6NS+2cjVngGcJxgHaKuJXntIK4j7?=
 =?us-ascii?Q?iIEJZDNwRYS+jlDmvDEQvbV07g8IAAjcRIYNuyPUnHJJmnfEAgCFMMa3c2kF?=
 =?us-ascii?Q?cbWXJ/WLbk1EtkHaso5EQoRTU7Z+fnCbc3QGFobX0f6ijn10P96XKIjc0EbB?=
 =?us-ascii?Q?rorkg1GihbPd6eDRDXmmUb+vppZyzyfa0nPcUt2gy9xkkghwbC9R?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: c7b4ff6e-473d-4a74-2571-08df5077482d
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:22:15.4073
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: enjTIA7xhXitxKNTy2t3bteY5q7z7aupWAKWUr3fVc1ai7r13cI+433M38we0FnOVoSSSIj3zhMKDw7YMDidjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7936

On Tue, Dec 01, 2026 at 07:16:58PM +0300, Oguzhan KAYNAK wrote:
> Commit 21fbdc4d0b1e ("ntb/ntb_tool: correct sscanf format for u64 and
> size_t in tool_peer_mw_trans_write") changed the format of the
> peer_mw_trans parser from "%lli:%zi" to "%llu:%zu". Unlike %lli, the
> kernel's vsscanf() parses %llu in base 10 only, so an address written in
> hexadecimal is read as 0, the ':' in the format no longer matches, and
> the write fails with -EINVAL.
> 
> This breaks the usage documented at the top of ntb_tool.c
> ("echo 0xADD0BA5E:16384 > $DBG_DIR/peer0/peer_mw_trans0") and the NTB
> selftest. tools/testing/selftests/ntb/ntb_test.sh writes back the "DMA
> Address" that mw_trans<N> prints with %pad, i.e. in hexadecimal. As the
> address format comes from ntb_tool itself, the first memory window test
> fails this way independent of the NTB hardware driver:
> 
>   Running mw0 tests on: 0000:00:04.0 /  0000:00:05.0
>   ntb_test.sh: line 117: echo: write error: Invalid argument
> 
> Split the input at the ':' and parse both fields with kstrtou64() and
> kstrtoul() in base 0. Both fields again take decimal, 0x-prefixed
> hexadecimal and 0-prefixed octal, as they did with "%lli:%zi" before
> that commit and as every other number ntb_tool reads does (kstrto*()
> with base 0, or %lli). Unlike with "%lli:%zi", a negative value,
> whitespace around a number and anything after a number (except the
> newline from echo) are rejected; a malformed size no longer reads as 0
> and unmaps the window. Document the rule next to the usage example.
> 
> Found by running the NTB selftest against a virtual NTB device in
> QEMU; the fix was tested the same way: the unmodified selftest passes,
> hexadecimal addresses and sizes are accepted ("0x1000:0x1000" maps 4096
> bytes), and "-1:16384", "0x1000:-1", "0x1000:16384x", "0x1000:",
> "0x1000" and ":16384" are rejected.
> 
> I directed an AI coding assistant (an LLM), which analysed the
> regression, drafted the fix and this changelog, and wrote and ran the
> QEMU tests; I reviewed and tested the result.
> 
> Fixes: 21fbdc4d0b1e ("ntb/ntb_tool: correct sscanf format for u64 and size_t in tool_peer_mw_trans_write")
> Cc: stable@vger.kernel.org
> Cc: yangqixiao <yangqixiao@inspur.com>
> Suggested-by: Koichiro Den <den@valinux.co.jp>
> Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>

Reviewed-by: Koichiro Den <den@valinux.co.jp>

> ---
> 
> Notes:
>     v3:
>     - Parse the size with kstrtoul(base 0) as well, so "0x1000:0x1000" maps
>       0x1000 bytes instead of reading the size as 0 and unmapping, and
>       anything after the size is rejected (Koichiro Den).
>     - Both fields now use base 0, as before 21fbdc4d0b1e and as the rest of
>       ntb_tool; document that in the usage comment (Koichiro Den, Dave Jiang).
>     - Describe the AI assistance in the changelog instead of the tag used
>       in v1 and v2, following Documentation/process/generated-content.rst.
>     
>     v2:
>     - Keep rejecting a negative address: split at ':' with strsep() and
>       parse the address with kstrtou64(base 0) instead of going back to
>       %lli (Koichiro Den).
>     
>     v2: https://lore.kernel.org/all/20261127154157.3541-1-kaynak.oguzhan0@gmail.com/
>     v1: https://lore.kernel.org/all/20261126031506.165973-1-kaynak.oguzhan0@gmail.com/
> 
>  drivers/ntb/test/ntb_tool.c | 20 +++++++++++++++++---
>  1 file changed, 17 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/ntb/test/ntb_tool.c b/drivers/ntb/test/ntb_tool.c
> index 7a88014..7a0f497 100644
> --- a/drivers/ntb/test/ntb_tool.c
> +++ b/drivers/ntb/test/ntb_tool.c
> @@ -168,6 +168,8 @@
>   * root@peer# head -c 7 $DBG_DIR/peer0/mw0
>   *
>   * # Map outbound memory window/check it settings (on peer device)
> + * # (address:size; like the other numbers here, each may be decimal,
> + * # 0x-prefixed hexadecimal or 0-prefixed octal; a size of 0 unmaps)
>   * root@peer# echo 0xADD0BA5E:16384 > $DBG_DIR/peer0/peer_mw_trans0
>   * root@peer# cat $DBG_DIR/peer0/peer_mw_trans0
>   *
> @@ -926,8 +928,10 @@ static ssize_t tool_peer_mw_trans_write(struct file *filep,
>  	struct tool_mw *outmw = outmw_wrap->mw;
>  	size_t buf_size, wsize;
>  	char buf[TOOL_BUF_LEN];
> -	int ret, n;
> +	char *addr_str, *size_str;
> +	unsigned long val;
>  	u64 addr;
> +	int ret;
>  
>  	buf_size = min(size, (sizeof(buf) - 1));
>  	if (copy_from_user(buf, ubuf, buf_size))
> @@ -935,10 +939,20 @@ static ssize_t tool_peer_mw_trans_write(struct file *filep,
>  
>  	buf[buf_size] = '\0';
>  
> -	n = sscanf(buf, "%llu:%zu", &addr, &wsize);
> -	if (n != 2)
> +	size_str = buf;
> +	addr_str = strsep(&size_str, ":");
> +	if (!size_str)
>  		return -EINVAL;
>  
> +	ret = kstrtou64(addr_str, 0, &addr);
> +	if (ret)
> +		return ret;
> +
> +	ret = kstrtoul(size_str, 0, &val);
> +	if (ret)
> +		return ret;
> +	wsize = val;
> +
>  	tool_free_peer_mw(outmw->tc, outmw->widx);
>  	if (wsize) {
>  		ret = tool_setup_peer_mw(outmw->tc, outmw_wrap->pidx,
> -- 
> 2.34.1
> 
