Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800447;
	b=TTT3KYdximPAD3dEYNcLfoBmgqOih5GtLZoZxt6Tw4q15O1WI3vlZrgGBovF7jxPIxfc
	 taUkRR5yCW5lGmbjPwAeL7YIKlrg192vNPTgz1+5DOaz2ahRe//uUTOimR3ZdlbQ4Fiup
	 ur0nyN6CMpcAhQ781NApnyzjaFeXrrPrYkFWRWkWl0HQB/o7d2S8W1gZL+kncNPmvyt+b
	 e5Au2WTFfzidU/W4lLfP8QUKTjhW1dKzC03SpwZPVDtSZm9unhD+pY1H/hZ053WPrCeLf
	 NqFRXBiVf0gbErlgnwnmy6JUipw0ECtSEGlA78F5VqHm+rkHq7Mhcj1NHWXiX/PnYDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800447;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Uld9mGWHW4n/lPo6+Cs9aZu/izQSEJXih72VwYc/fbk=;
	b=IdCJN+PRIW7moiy9M2FYGar06+7fUQFuzb6+LjpkNPjlYrZWMFbvVzbm67GmJHX0/q/8
	 5UBvymhbU6vH86e9tl+dCaJ9l/pZrc03OcDLmzqs0YoWYGeVqC33H9NRiqnjpl3tUn5dz
	 Ig97O/EBL/1hvTPTtXgmFqoOczybnRgQ/NDemdlvB1mme7CVvtYa0ASaeJ28pvcQiIP5K
	 RmF2TQRSeACYIjKL7SXuM79QnRPd3NxVv2Zf4hVOZztIlmaWKO7IJYxjD0f+R5t7ux52z
	 BAKxTgImtgcMN/Q3oN0TECBGg8kfU3eQ+fvvpJ1FMGsTHgsPJunF40Xc1pkf5SE/tqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ablWcjPe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5589606A32D;
	Wed,  9 Dec 2026 07:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ablWcjPe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8B1A1F0092B;
	Wed,  9 Dec 2026 07:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796800447;
	bh=Uld9mGWHW4n/lPo6+Cs9aZu/izQSEJXih72VwYc/fbk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ablWcjPe9K/UqQJp5X8O5b2PQjxq0nMNuzpFPQmhDtgsznsQuPMKd4qZnG7ik+wYn
	 VZ0FOYwjjbZ0F4bnI2Oz6V2UHJ81wGSuG20Nab9xXPerUm6QF8LUHdZmp/0HzLQhMW
	 FPCUEOjgfRM/CPILYygg6dmnNQ+uNU4paBHuiNjQ=
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] docs: coding-assistants: Tell assistants to
 search the lists for an earlier fix
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, w@1wt.eu, sashal@kernel.org, 
 arighi@nvidia.com, rostedt@goodmis.org, tj@kernel.org, 
 konstantin@linuxfoundation.org, ljs@kernel.org, 
 laurent.pinchart@ideasonboard.com, kernel-team@meta.com
In-Reply-To: <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
References: <cover.1796791543.git.chris@chrisdown.name>
 <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
Date: Wed, 09 Dec 2026 07:14:03 +0000
Message-Id: <179680044314.1798211.6902165268888980152.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=598;
 i=konstantin@linuxfoundation.org; h=from:subject:message-id;
 bh=iChsatrgwnhDEPAdXO0vNNqxQZ1EyABre3Vufn+ml/0=;
 b=owGbwMvMwCW27YjM47CUmTmMp9WSGLIl/u9ZuSFA4Kl2fXWeho348UmbSm+de2WS8OzgtUm8B
 kYJ2sZVHaUsDGJcDLJiiixl+2I3BRU+9JBL7zGFmcPKBDKEgYtTACbC9pqR4YboM9meaQ7Tf8m/
 2/cuyCmmu9xhTezKiT9v/TkkeOqMuR8jw5Tja6ceLDvPeWixbDjrqsj66w4GNwW4cgSLrue6PMy
 3YQQA
X-Developer-Key: i=konstantin@linuxfoundation.org; a=openpgp;
 fpr=DE0E66E32F1FDD0902666B96E63EDCA9329DD07E

On Wed, 09 Dec 2026 01:26:28 -0500, Chris Down <chris@chrisdown.name> wrote:
> This would have helped recently with a sched_ext fix [0]. In that case,
> the LLM checked that v7.4-rc5 still had the bug, wrote a reproducer and
> fix, and the patch was applied shortly minutes after it was posted.
> Unfortunately it then was backed out shortly afterwards because a fix
> for the same bug had been on the list since May and was acked in June
> [1].
> 
> [...]

Reviewed-by: Konstantin Ryabitsev <konstantin@linuxfoundation.org>

-- 
Konstantin Ryabitsev <konstantin@linuxfoundation.org>
