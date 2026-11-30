Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041975;
	b=LBIWHWm+yh/MJ14yVjf40v0lN/gA7ZCCASWRUpiePpEtQJlgNQXlomc0TqXvRiSoMgYi
	 2JY3QtZu4F5HNhFCLYkG9q3YSvxnooTJyzgdaeMqjvFwGsmLrX5RHjF77WzN74vARdm19
	 3255M6y93fRJzJJTEkFm20y04FqrENQywtOY2gMCOBaMPmslkDUpe9ojmviRyNjHEqilv
	 wxpfTt3iLQ6pAu0kX3/Y+MA+xd7qYsNdVN5Wkp9ypKIy7i9sprRQcrImZLWuU84qyt0Ex
	 Vxtgfp6pV+0Lj4JJ1Lbh6gwJceXm99OImPOCCq1A0WFka7oaB0xEJ+B6RNr6f0mEZ5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041975;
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
	bh=SogUIAYvwXKV350MBLF1JdTHY2J9lJFwn1RJsdMiphQ=;
	b=4o/ghsr9qAdkqPZKS/NUFtxKnAoDa3L161vdTMLo9UyqXPcXpQeRbREtgiZiqj4bDAAl
	 Ecg9y7Yu7xv7a03TWgToQXy2PnMpoOIOmq915jCSr+CbLN4rB+NxQKds7Ci6puWBbJja4
	 8jFsiWG7b/Vx5/B64opXqm6397znjMBKfeka+DI8+So8AqcqutV6pUXDEDozMxveV95OF
	 dypAD6FAhK0WTm7PWEYpngPM2MKvEDwBX2yTqGNpqZOI0gpTzzI8TBjXtwRyfGzDpStLi
	 gndEOMhEbWmXf4lpFgPzp+rZYPMWU9l4HR0SQI0fQ7+kLTYadpwBHZMk7e8RYUh49sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Fblu8DQR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.90
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021090.outbound.protection.outlook.com [52.101.125.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8003E606A320;
	Mon, 30 Nov 2026 12:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8003E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Fblu8DQR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HIGhjoNeFrdAC7A66MI09KcZvXm9G5lVpH+Lv1xW/e65u9qdLmbp1kHm8Ci30b0Dy7SViY8TAxQKv5IFffLM3By+slcxqFf/8eWKFwzCLWRs2YJVWVV5pMmtOvaPJTqq4+ZssH7Un89oRm59NsIHxGzIHJ4SR4J16S203KaMNo+hRiZ+T8/wRTxLW+i08s4hZUQ8EDYSiNrCt7BSeo298Nsg9D+kNKJ/9bmP2wn6XDR7SW+QwzIoDtXV5g338nOeboohPEe085ttpy5CiA1/RV+Pt7i3azxE0tMu9oiwjZvvu6JPCwKWNjZ0XXSStuM/cRapuvF0zRJwlsKUFBPKYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SogUIAYvwXKV350MBLF1JdTHY2J9lJFwn1RJsdMiphQ=;
 b=KsI4f+m7GVsmPOHdGcrox/dh/hM5nDVHBTJnI2fizsKALka2VRpSa6AyYOnzO4gEapl5RtmHXd6d/Xx5rq7zrUKuf7o5wyzEY3oR6jpf5xQJaLXLOF6bFOuoYuHDoxvsXyZ62q605rzd/2hw4LiulwAtsG5WXmdgvw9IYIEOXrfjiG2YExatp0b7RoS5G5nwo2Gsyw9mf3VoPy49Zbwr45NyTziGqj5yJ4wM5LPxmnTXiuD1M5O+DFiUSItdlu5fVl444S4MhWU2Y1RJHqLW0BjyV7rGhCUB6pcVBZsDbr5IXKD6ZiGm9L6frBwqeZGYyGXPKlkGnWVtou38FudNkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SogUIAYvwXKV350MBLF1JdTHY2J9lJFwn1RJsdMiphQ=;
 b=Fblu8DQROnjPD477v+GgBWgzgYKSCjJ7K+UJd8kFip+jalKWInB28PQy86hGsYFE+o2s/JA2DscWEyzoauPQrS2QwGf2Mk0xkEpz5UxpBw5vkmR8oO3tNajIMPd8ecpBLDLdUyQtbdjNBbpOmIJy2OoQuRnG18iAkqrDR2n2y4U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TY4P286MB5409.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:264::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 12:32:49 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:32:49 +0000
Date: Mon, 30 Nov 2026 21:32:47 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Cc: Jon Mason <jdmason@kudzu.us>, Dave Jiang <dave.jiang@intel.com>, 
	Allen Hubbe <allenbh@gmail.com>, ntb@lists.linux.dev, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, yangqixiao <yangqixiao@inspur.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2] ntb: ntb_tool: accept hexadecimal addresses in
 peer_mw_trans again
Message-ID: <aw1hCuLuy095Js8m@z790sl>
References: <20261127154157.3541-1-kaynak.oguzhan0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127154157.3541-1-kaynak.oguzhan0@gmail.com>
X-ClientProxiedBy: TYWPR01CA0047.jpnprd01.prod.outlook.com
 (2603:1096:400:17f::12) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TY4P286MB5409:EE_
X-MS-Office365-Filtering-Correlation-Id: a69a4b35-315e-46d5-979c-08df4ede0b68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261021135927099003|261022105027099003|261009223027099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	GwgtjHcGuj4n6IwIymnVgfN7gZgM5ccX+LC78qcYwwwRdXkNsQKDYnpz5uzhvQGDgzxmDiJm8MAAOAH4VH1tLqIm1dUnEAZga/7vH0yxWDTyZclrevnfmUNZbc+tcY0SIlb1YJkFy45xC0WbSpAT16923Eimao9u+sHDmjVs/GodeYOQ8UWaK+c4QA+x6dTsoW4T6nS54un+KgRTnqcP4FKyZRwRS3j5kshl7HxNjIp8/8s9A01LPEPk4yiPTEXAm0xNrKmMqYqJ04CVZlZqT6SE5cJSRwCFNhW9X1HoY3Vso23SWojJRVGSnIJhqojeq1TLdF1QDzW4ox0CZrBHWTeLpNq+DJmgGUuhaB2cUVYUwfyBHNIpZuJqUa7l1btY5DvtskclW+SZDpE/YhTm0EcDCMWDrDkmoyLJYoy6+fN/8yd9Moyruxoitela7ojtCUJuDUGBDrM8h6ycK3YJtCu9I7wK1Q4jmKq5maL9EaRnkUCsSaaabMELxNGmAf7kSOAUTHVsGEY0Kn5w3mXw5Mt+O1VrgKiPu4aEr9NcZ+PJ2qDPsqwYFqe2Ck3SZOe+3zOkaCvcpY6Zb+vNeXxcAMmB/FQIyZa/r6yLT5pHR+KJjUguDZUjEI/IIYhCEUO2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261021135927099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dyr3qf4CebHjgVLg2l4epchpoPt1OKLHR+Ft/Q7wW4zVk2TaLBO1NxLhj46F?=
 =?us-ascii?Q?nL0GURyLkWJjbWsyx5EpFZGnKRTtjLpbosJMOZ5JtD/+uXyYFWop+CYSxTPF?=
 =?us-ascii?Q?Mqsqd0Fhe08ffz7yFhmaRV314GtsxPGTQaTC9QQQS6Ezm5eRZ1kknGiLkeRM?=
 =?us-ascii?Q?rtLEA/AbBjPvIA8m9aDTTKtT4LtotDtx72lsZ6ZsUDCAGWGZmb+dIh1IrtbL?=
 =?us-ascii?Q?RNBjU2RVXUuYuQrC6ESX1SaKX0AsdqBgCqQdlaRNwGk92o96h9CpsqWCWOi2?=
 =?us-ascii?Q?E3rsXdm3FbuMWwaJn0xVVS+PGvlH7ON9MF+HGUo1wtO9/UqwMoNuKgGuEB8m?=
 =?us-ascii?Q?6FxCwcQJy3u9rtwzy/UkiQPBLAOGPbFV+XeWft6bnaXTzP4xs8woZ93kNnGY?=
 =?us-ascii?Q?WwbBnIBmYp8MXVxon/vq+FVaLHza4JewLUOPs2YMUlbX/pMT7JvRdzd67HRB?=
 =?us-ascii?Q?+vvuc/1F2Tm1AkkIP3LFyFzVdNpVagK6vgDymCm9PdREEV2yirYmGIph/XXo?=
 =?us-ascii?Q?1X8mZ3IUBUMKibSUAMRSDRQKkzBbejevidL/RWKzysNksG/zT/roeBg4QHGz?=
 =?us-ascii?Q?bgFjczSjKWAKEucAmZ6bOchDc5bMuZ6WU+fKoDKfBnY4I31uXkygvgGJjjep?=
 =?us-ascii?Q?tSQBH98kiFo2wnYxrSqWHESVS7IhC+S+Kz13FjxsS4phdif+9HYIA81GxkDY?=
 =?us-ascii?Q?BExQepI8tpEceoBSObhwwNCWqR7dgaiz5reX1bgh9eNvSeB7d8a/CbZp38ul?=
 =?us-ascii?Q?hiRjlJCPz2YlQFsHnanSzoik6WliRLt6gmPl6v/GFDuarl4l0OmMQfKMmnhN?=
 =?us-ascii?Q?LB2eN6Wdu1lLLo4k2Hi101A+NU4oDr/2I6cT2JyPYO6SyyIchLOM1oB1LP+S?=
 =?us-ascii?Q?33GClJ02+CeZc6zwB+J56a/lTXSVXuAuvcAE+FgMiOoivjR9bn2+7qmsS3TZ?=
 =?us-ascii?Q?SUVxpMF3NOXTzGA2r4332HRWGJrfj4Wm7AO5gdWcFyUmTxhLjpqxbe3wSz59?=
 =?us-ascii?Q?rEbF5KNs1zIl/doHqbYBTeTZH9U/i+Te6zYanpwPjyUCL8/lThoUO4rFhXnS?=
 =?us-ascii?Q?/sc0gMGaFM5Rpf9PlMp1CUdS1KeR4dGTgiNZAmXGZVwJHjq/Ku8R9vYxFyKM?=
 =?us-ascii?Q?syodS7E6or9wzKlgPoJOBUIpfH4LgcIMxdgcvqTKI11CBj6m3lLrJq+MT+jn?=
 =?us-ascii?Q?0Be9SFLeBEScTwFc8iBO1cA6drHbOdA7tabMN6TjxqH0WmtYFcUKnPj0zNmd?=
 =?us-ascii?Q?dvOKkVYoY7v/RDTeIr7aKmdlmaoAmWjJ4DR+7H1anfTYYW9p9894Cub0r84b?=
 =?us-ascii?Q?QJ1udcnXlZjkvSbIkqiVShdZUC/TCFZKfvKobr2CCZbtZ50LMqbDFFh/iGhS?=
 =?us-ascii?Q?v51y8Xd5ppm0lVPm0E0VpdJ44geGbXbVO+3i7bfgZOwevjJqOIKA0S1WI/DC?=
 =?us-ascii?Q?KMs3ufaInyCNFYG0HDiogEm7SXmfVfwMnPKGFJFiUpKlvR1F+w74dkjAwvDA?=
 =?us-ascii?Q?RDi3n9wD3oC7pT4i0uWJ1fLSkvQBBPuRu8BPn41eCf7gbepAfva6zLPUBzOo?=
 =?us-ascii?Q?9ecgflmI/vZAIQ9PC8dq7D5ahRSjFc8PS/emoh/5O97eBPA0hn3yi0bD++A4?=
 =?us-ascii?Q?oNJ48VwgWlj15wTItemMAMcwXMcGclHP87jjr+AlXiHBgJkgwsSRXxsOJqv3?=
 =?us-ascii?Q?5uPUDxzjwXEAd01cEuyrzKuE9dOZbBUj3UYA1Fyu1FLjV4C3uBI9k7KmEegN?=
 =?us-ascii?Q?Ub1w1luc+VxNuF/uIKhaGGLM/xuniVsNuogwms7k/C8A94Q7W7F5?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: a69a4b35-315e-46d5-979c-08df4ede0b68
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:32:49.3824
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ImauVPyF7vFpI9Zc1UJq9IpXgO1L2jzsYw/PlzLVYe00N14lQSh1it+LIrglrWzutW5G21425WAuieCjqQSZJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4P286MB5409

On Fri, Nov 27, 2026 at 06:41:57PM +0300, Oguzhan KAYNAK wrote:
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
> Split the input at the ':' and parse the address with kstrtou64() in
> base 0, which accepts decimal and hexadecimal. A negative address stays
> rejected, as it is since that commit. The size is parsed with %zu as
> before.
> 
> Found by running the NTB selftest against a virtual NTB device in
> QEMU; the fix was tested the same way (the unmodified selftest passes,
> hexadecimal writes to peer_mw_trans0 succeed, and malformed input
> including a negative address is rejected).
> 
> Fixes: 21fbdc4d0b1e ("ntb/ntb_tool: correct sscanf format for u64 and size_t in tool_peer_mw_trans_write")
> Cc: stable@vger.kernel.org
> Cc: regressions@lists.linux.dev
> Cc: yangqixiao <yangqixiao@inspur.com>
> Suggested-by: Koichiro Den <den@valinux.co.jp>
> Assisted-by: LLM
> Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
> ---
> v2:
> - Keep rejecting a negative address: split at ':' with strsep() and
>   parse the address with kstrtou64(base 0) instead of going back to
>   %lli (Koichiro Den).
> - Koichiro's Reviewed-by on v1 is not carried over, as the code changed.
> 
> v1: https://lore.kernel.org/all/20261126031506.165973-1-kaynak.oguzhan0@gmail.com/
> 
>  drivers/ntb/test/ntb_tool.c | 15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
> 
> --- a/drivers/ntb/test/ntb_tool.c
> +++ b/drivers/ntb/test/ntb_tool.c
> @@ -927,7 +927,8 @@ static ssize_t tool_peer_mw_trans_write(
>  	struct tool_mw *outmw = outmw_wrap->mw;
>  	size_t buf_size, wsize;
>  	char buf[TOOL_BUF_LEN];
> -	int ret, n;
> +	char *addr_str, *size_str;
> +	int ret;
>  	u64 addr;
>  
>  	buf_size = min(size, (sizeof(buf) - 1));
> @@ -936,8 +937,16 @@ static ssize_t tool_peer_mw_trans_write(
>  
>  	buf[buf_size] = '\0';
>  
> -	n = sscanf(buf, "%llu:%zu", &addr, &wsize);
> -	if (n != 2)
> +	size_str = buf;
> +	addr_str = strsep(&size_str, ":");
> +	if (!size_str)
> +		return -EINVAL;
> +
> +	ret = kstrtou64(addr_str, 0, &addr);
> +	if (ret)
> +		return ret;
> +
> +	if (sscanf(size_str, "%zu", &wsize) != 1)

With v2, "0x1000:0x1000" now just clears the MW and returns success.
Shouldn't that only happen when the whole size field really represents zero
(e.g. "0x1000:0")?

My first thought was to use kstrtou64(.., 0, ..) for both fields. But should
"010" mean 8 or 10? Looking into it, it seems that "010:010" was (8, 8) before
21fbdc4d0b1e, is (10, 10) on mainline, and would be (8, 10) with v2.. :(

I think the choice of base is the maintainer's call, but AFAIC it would be nice
to document whichever rule we settle on.

Best regards,
Koichiro Den

>  		return -EINVAL;
>  
>  	tool_free_peer_mw(outmw->tc, outmw->widx);
> -- 
> 2.34.1
> 
